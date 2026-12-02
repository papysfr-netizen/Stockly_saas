import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../models/eleve.dart';
import '../../models/frais.dart';
import '../../models/scolarite.dart';
import '../../providers/providers.dart';
import '../../services/calculs.dart';
import '../../services/pdf_service.dart';
import '../../widgets/common.dart';

const motifsPaiement = [
  'Minerval — 1re tranche',
  'Minerval — 2e tranche',
  'Minerval — 3e tranche',
  "Frais d'inscription",
  'Frais connexes',
  "Frais d'examen (ENAFEP, TENASOSP, Exetat)",
  'Uniforme',
  'Fournitures',
  'Transport',
  'Autre',
];

/// Saisit un paiement pour [eleve], l'enregistre et propose d'imprimer le reçu.
/// Avec des catégories de frais, on choisit ce qui est payé (ou la
/// répartition automatique) ; avec un taux du jour, le parent peut payer en
/// USD ou en CDF, converti dans la devise de l'école.
Future<void> encaisserPaiement(BuildContext context, WidgetRef ref, Eleve eleve) async {
  final ecole = ref.read(ecoleProvider).value!;
  final classes = ref.read(toutesClassesProvider).valueOrNull ?? const [];
  final classe = classes.where((c) => c.id == eleve.classeId).firstOrNull;
  final anciens = ref.read(paiementsProvider(eleve.id)).valueOrNull ?? const [];
  final situation = situationFrais(
    rubriques: ecole.rubriques,
    montants: classe?.montants ?? const {},
    paiements: anciens,
    arriere: eleve.arriere,
  );
  final avecRubriques = situation.any((l) => l.rubriqueId != null);

  final montant = TextEditingController();
  final reference = TextEditingController();
  String mode = modesPaiement.first;
  String motif = motifsPaiement.first;
  String? rubriqueId; // null = répartition automatique
  String devise = ecole.devise;
  String? erreurReference;
  double? saisi() => double.tryParse(montant.text.replaceAll(' ', '').replaceAll(',', '.'));

  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) {
        final v = saisi();
        final converti = v == null ? null : convertir(v, de: devise, vers: ecole.devise, tauxCdf: ecole.tauxCdf);
        return AlertDialog(
          title: Text('Paiement — ${eleve.nomComplet}'),
          content: SizedBox(
            width: 440,
            child: ListView(shrinkWrap: true, children: [
              if (avecRubriques) ...[
                DropdownButtonFormField<String?>(
                  initialValue: rubriqueId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Pour'),
                  items: [
                    const DropdownMenuItem<String?>(value: null, child: Text('Répartition automatique (le plus ancien dû d\'abord)')),
                    for (final l in situation.where((l) => l.rubriqueId != null))
                      DropdownMenuItem<String?>(
                        value: l.rubriqueId,
                        child: Text('${l.libelle} — reste ${formatMontant(l.reste, devise: ecole.devise)}'),
                      ),
                  ],
                  onChanged: (x) => setState(() {
                    rubriqueId = x;
                    final l = situation.where((l) => l.rubriqueId == x).firstOrNull;
                    if (l != null && montant.text.isEmpty && l.reste > 0) {
                      montant.text = formatPoints(arrondir(
                          convertir(l.reste, de: ecole.devise, vers: devise, tauxCdf: ecole.tauxCdf), devise));
                    }
                  }),
                ),
                const SizedBox(height: 12),
              ],
              if (ecole.devisesAcceptees.length > 1) ...[
                SegmentedButton<String>(
                  segments: [for (final d in ecole.devisesAcceptees) ButtonSegment(value: d, label: Text(d))],
                  selected: {devise},
                  onSelectionChanged: (x) => setState(() => devise = x.first),
                ),
                const SizedBox(height: 8),
              ],
              TextField(
                controller: montant,
                autofocus: !avecRubriques,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: 'Montant versé', suffixText: devise),
                onChanged: (_) => setState(() {}),
              ),
              if (devise != ecole.devise && converti != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('= ${formatMontant(arrondir(converti, ecole.devise), devise: ecole.devise)} '
                      '(1 USD = ${formatPoints(ecole.tauxCdf)} CDF)'),
                ),
              if (!avecRubriques) ...[
                const SizedBox(height: 12),
                DropdownButtonFormField(
                  initialValue: motif,
                  decoration: const InputDecoration(labelText: 'Motif'),
                  items: [for (final m in motifsPaiement) DropdownMenuItem(value: m, child: Text(m))],
                  onChanged: (v) => setState(() => motif = v!),
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField(
                initialValue: mode,
                decoration: const InputDecoration(labelText: 'Mode de paiement'),
                items: [for (final m in modesPaiement) DropdownMenuItem(value: m, child: Text(m))],
                onChanged: (v) => setState(() => mode = v!),
              ),
              if (modesAvecReference.contains(mode)) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: reference,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: estMobileMoney(mode) ? 'N° de transaction $mode' : 'Référence du virement',
                    helperText: estMobileMoney(mode) ? 'Figure dans le SMS de confirmation reçu' : null,
                    errorText: erreurReference,
                  ),
                ),
              ],
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
            FilledButton(
              onPressed: () {
                if (modesAvecReference.contains(mode) && reference.text.trim().isEmpty) {
                  setState(() => erreurReference = 'Indiquez le numéro de transaction');
                  return;
                }
                Navigator.pop(c, true);
              },
              child: const Text('Encaisser'),
            ),
          ],
        );
      },
    ),
  );
  final verse = saisi();
  if (ok != true || !context.mounted) return;
  if (verse == null || verse <= 0) {
    showMessage(context, 'Montant invalide', erreur: true);
    return;
  }
  final valeur = arrondir(convertir(verse, de: devise, vers: ecole.devise, tauxCdf: ecole.tauxCdf), ecole.devise);
  final libelle = !avecRubriques
      ? motif
      : rubriqueId == null
          ? 'Frais scolaires'
          : situation.firstWhere((l) => l.rubriqueId == rubriqueId).libelle;

  final repo = ref.read(schoolRepoProvider);
  final me = ref.read(meProvider);
  try {
    final p = await repo.encaisser(Paiement(
      id: '',
      eleveId: eleve.id,
      classeId: eleve.classeId,
      montant: valeur,
      motif: libelle,
      mode: mode,
      reference: modesAvecReference.contains(mode) ? reference.text.trim() : '',
      rubriqueId: rubriqueId,
      devise: devise,
      montantVerse: devise == ecole.devise ? null : verse,
      taux: devise == ecole.devise ? 0 : ecole.tauxCdf,
      date: DateTime.now(),
      encaissePar: me.nom,
    ));
    if (!context.mounted) return;
    final tous = {for (final x in [...anciens, p]) x.id: x}.values;
    final reste = resteAPayer((classe?.fraisScolarite ?? 0) + eleve.arriere, tous);
    final imprimer = await confirmer(context,
        'Paiement de ${formatMontant(valeur, devise: ecole.devise)} enregistré (reçu ${p.recuNumero}).\nImprimer le reçu ?');
    if (!imprimer) return;
    final bytes = await PdfService.recu(
        ecole: ecole, paiement: p, eleve: eleve, classe: classe, resteAPayer: reste,
        situation: situationFrais(rubriques: ecole.rubriques, montants: classe?.montants ?? const {}, paiements: tous, arriere: eleve.arriere));
    await PdfService.afficher(bytes, 'recu_${p.recuNumero}.pdf');
  } catch (e) {
    if (context.mounted) showMessage(context, 'Erreur : $e', erreur: true);
  }
}

/// Réimprime le reçu d'un paiement existant.
Future<void> imprimerRecu(WidgetRef ref, Eleve eleve, Paiement p) async {
  final ecole = ref.read(ecoleProvider).value!;
  final classes = ref.read(toutesClassesProvider).valueOrNull ?? const [];
  final classe = classes.where((c) => c.id == eleve.classeId).firstOrNull;
  final tous = ref.read(paiementsProvider(eleve.id)).valueOrNull ?? const [];
  final reste = resteAPayer((classe?.fraisScolarite ?? 0) + eleve.arriere, tous);
  final bytes = await PdfService.recu(
      ecole: ecole, paiement: p, eleve: eleve, classe: classe, resteAPayer: reste,
      situation: situationFrais(rubriques: ecole.rubriques, montants: classe?.montants ?? const {}, paiements: tous, arriere: eleve.arriere));
  await PdfService.afficher(bytes, 'recu_${p.recuNumero}.pdf');
}
