import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../models/eleve.dart';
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
Future<void> encaisserPaiement(BuildContext context, WidgetRef ref, Eleve eleve) async {
  final montant = TextEditingController();
  final reference = TextEditingController();
  String mode = modesPaiement.first;
  String? erreurReference;
  String motif = motifsPaiement.first;
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text('Paiement — ${eleve.nomComplet}'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            controller: montant,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Montant'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField(
            value: motif,
            decoration: const InputDecoration(labelText: 'Motif'),
            items: [for (final m in motifsPaiement) DropdownMenuItem(value: m, child: Text(m))],
            onChanged: (v) => setState(() => motif = v!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField(
            value: mode,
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
      ),
    ),
  );
  final valeur = double.tryParse(montant.text.replaceAll(' ', '').replaceAll(',', '.'));
  if (ok != true || !context.mounted) return;
  if (valeur == null || valeur <= 0) {
    showMessage(context, 'Montant invalide', erreur: true);
    return;
  }

  final repo = ref.read(schoolRepoProvider);
  final me = ref.read(meProvider);
  try {
    final p = await repo.encaisser(Paiement(
      id: '',
      eleveId: eleve.id,
      classeId: eleve.classeId,
      montant: valeur,
      motif: motif,
      mode: mode,
      reference: modesAvecReference.contains(mode) ? reference.text.trim() : '',
      date: DateTime.now(),
      encaissePar: me.nom,
    ));
    if (!context.mounted) return;
    final ecole = ref.read(ecoleProvider).value!;
    final classes = ref.read(toutesClassesProvider).valueOrNull ?? const [];
    final classe = classes.where((c) => c.id == eleve.classeId).firstOrNull;
    final anciens = ref.read(paiementsProvider(eleve.id)).valueOrNull ?? const [];
    final tous = {for (final x in [...anciens, p]) x.id: x}.values;
    final reste = resteAPayer((classe?.fraisScolarite ?? 0) + eleve.arriere, tous);
    final imprimer = await confirmer(context,
        'Paiement de ${formatMontant(valeur, devise: ecole.devise)} enregistré (reçu ${p.recuNumero}).\nImprimer le reçu ?');
    if (!imprimer) return;
    final bytes = await PdfService.recu(
        ecole: ecole, paiement: p, eleve: eleve, classe: classe, resteAPayer: reste);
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
      ecole: ecole, paiement: p, eleve: eleve, classe: classe, resteAPayer: reste);
  await PdfService.afficher(bytes, 'recu_${p.recuNumero}.pdf');
}
