import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/format.dart';
import '../../models/depense.dart';
import '../../models/ecole.dart';
import '../../models/scolarite.dart';
import '../../providers/providers.dart';
import '../../services/caisse.dart';
import '../../services/excel_export.dart';
import '../../services/fichier.dart';
import '../../services/pdf_service.dart';
import '../../services/rapport_financier.dart';
import '../../widgets/common.dart';
import '../settings/frais_card.dart';

/// Caisse du jour : solde d'ouverture, entrées et sorties en espèces par
/// devise, mouvements Mobile Money et banque, dépenses, arrêté de caisse.
class CaisseScreen extends ConsumerStatefulWidget {
  const CaisseScreen({super.key});
  @override
  ConsumerState<CaisseScreen> createState() => _CaisseScreenState();
}

class _CaisseScreenState extends ConsumerState<CaisseScreen> {
  DateTime _jour = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final ecole = ref.watch(ecoleProvider).valueOrNull;
    final paiements = ref.watch(paiementsProvider(null)).valueOrNull;
    final depenses = ref.watch(depensesProvider).valueOrNull;
    final arretes = ref.watch(arretesProvider).valueOrNull;
    if (ecole == null || paiements == null || depenses == null || arretes == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final tous = mouvements(paiements, depenses, ecole.devise);
    final cle = isoDay(_jour);
    final duJour = [for (final m in tous) if (isoDay(m.date) == cle) m];
    final arrete = arretes.where((a) => a.jour == cle).firstOrNull;
    final devises = {...ecole.devisesAcceptees, for (final m in tous) m.devise}.toList();
    final bilans = {for (final d in devises) d: bilanCaisse(jour: _jour, devise: d, tous: tous, arretes: arretes)};
    final theme = Theme.of(context);
    final aujourdhui = cle == isoDay(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => editerDepense(context, ref, ecole, jour: _jour),
        icon: const Icon(Icons.remove_circle_outline),
        label: const Text('Dépense'),
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
        Card(child: TauxDuJour(ecole: ecole)),
        Card(
          child: ListTile(
            leading: const Icon(Icons.summarize_outlined),
            title: const Text('Rapport financier'),
            subtitle: const Text('Encaissements, dépenses, résultat et recouvrement — PDF ou Excel'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => ouvrirRapportFinancier(context, ref, ecole),
          ),
        ),
        Row(children: [
          IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => setState(() => _jour = _jour.subtract(const Duration(days: 1)))),
          Expanded(
            child: TextButton(
              onPressed: () async {
                final d = await showDatePicker(
                    context: context, initialDate: _jour, firstDate: DateTime(2020), lastDate: DateTime.now());
                if (d != null) setState(() => _jour = d);
              },
              child: Text(
                  aujourdhui ? "Aujourd'hui, ${DateFormat('d MMMM', 'fr_FR').format(_jour)}" : DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(_jour),
                  style: theme.textTheme.titleMedium),
            ),
          ),
          IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: aujourdhui ? null : () => setState(() => _jour = _jour.add(const Duration(days: 1)))),
        ]),
        for (final d in devises)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Caisse (espèces) — $d', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                _ligne('Solde d\'ouverture', bilans[d]!.ouverture, d),
                _ligne('+ Entrées', bilans[d]!.entrees, d, couleur: Colors.green),
                _ligne('− Sorties', bilans[d]!.sorties, d, couleur: theme.colorScheme.error),
                const Divider(),
                _ligne('Solde attendu', bilans[d]!.attendu, d, gras: true),
                if (arrete != null && arrete.compte.containsKey(d)) ...[
                  _ligne('Compté à l\'arrêté', arrete.compte[d]!, d),
                  _ligne('Écart', arrete.ecart(d), d,
                      gras: true, couleur: arrete.ecart(d).abs() < 0.005 ? Colors.green : theme.colorScheme.error),
                ],
              ]),
            ),
          ),
        if (duJour.any((m) => !m.especes))
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Mobile Money et banque (hors caisse)', style: theme.textTheme.titleMedium),
                for (final e in _parMode(duJour.where((m) => !m.especes)).entries)
                  _ligne(e.key, e.value.$1, e.value.$2),
              ]),
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: arrete == null
              ? FilledButton.icon(
                  onPressed: () => _arreter(ecole, devises, bilans),
                  icon: const Icon(Icons.lock_clock),
                  label: const Text('Arrêter la caisse de ce jour'),
                )
              : ListTile(
                  leading: const Icon(Icons.verified_outlined, color: Colors.green),
                  title: Text('Caisse arrêtée par ${arrete.par}'),
                  subtitle: arrete.note.isEmpty ? null : Text(arrete.note),
                ),
        ),
        Text('Mouvements du jour (${duJour.length})', style: theme.textTheme.titleMedium),
        Card(
          child: Column(children: [
            for (final m in duJour.reversed)
              ListTile(
                dense: true,
                leading: Icon(m.entree ? Icons.south_west : Icons.north_east,
                    color: m.entree ? Colors.green : theme.colorScheme.error),
                title: Text(m.libelle),
                subtitle: Text([
                  DateFormat('HH:mm').format(m.date),
                  m.mode,
                  if (m.depense != null) m.depense!.categorie,
                  if (m.depense?.beneficiaire.isNotEmpty ?? false) m.depense!.beneficiaire,
                ].join(' · ')),
                trailing: Text('${m.entree ? '+' : '−'} ${formatMontant(m.montant, devise: m.devise)}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: m.entree ? Colors.green : theme.colorScheme.error)),
                onTap: m.depense == null || !ref.read(meProvider).isAdmin
                    ? null
                    : () => editerDepense(context, ref, ecole, depense: m.depense),
              ),
            if (duJour.isEmpty) const ListTile(title: Text('Aucun mouvement ce jour.')),
          ]),
        ),
      ]),
    );
  }

  Map<String, (double, String)> _parMode(Iterable<MouvementCaisse> ms) {
    final r = <String, (double, String)>{};
    for (final m in ms) {
      final cle = '${m.mode} (${m.devise}) ${m.entree ? 'entrées' : 'sorties'}';
      r[cle] = ((r[cle]?.$1 ?? 0) + m.montant, m.devise);
    }
    return r;
  }

  Widget _ligne(String libelle, double v, String devise, {bool gras = false, Color? couleur}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(children: [
          Expanded(child: Text(libelle, style: TextStyle(fontWeight: gras ? FontWeight.bold : null))),
          Text(formatMontant(v, devise: devise),
              style: TextStyle(fontWeight: gras ? FontWeight.bold : null, color: couleur)),
        ]),
      );

  Future<void> _arreter(Ecole ecole, List<String> devises, Map<String, BilanCaisse> bilans) async {
    final champs = {for (final d in devises) d: TextEditingController(text: formatPoints(bilans[d]!.attendu))};
    final note = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Arrêté de caisse'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Comptez l\'argent présent dans la caisse et saisissez le montant de chaque devise.'),
          for (final d in devises)
            TextField(
              controller: champs[d],
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Compté en $d',
                helperText: 'Attendu : ${formatMontant(bilans[d]!.attendu, devise: d)}',
                suffixText: d,
              ),
            ),
          TextField(controller: note, decoration: const InputDecoration(labelText: 'Observation (facultatif)')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Arrêter la caisse')),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await run(
      context,
      () => ref.read(schoolRepoProvider).arreterCaisse(ArreteCaisse(
            jour: isoDay(_jour),
            attendu: {for (final d in devises) d: bilans[d]!.attendu},
            compte: {
              for (final d in devises) d: double.tryParse(champs[d]!.text.replaceAll(',', '.').replaceAll(' ', '')) ?? 0,
            },
            par: ref.read(meProvider).nom,
            note: note.text.trim(),
          )),
      succes: 'Caisse arrêtée.',
    );
  }
}

String formatPoints(double v) => NumberFormat('0.##', 'en').format(v);

/// Saisie (ou correction par la direction) d'une dépense.
Future<void> editerDepense(BuildContext context, WidgetRef ref, Ecole ecole, {Depense? depense, DateTime? jour}) async {
  final libelle = TextEditingController(text: depense?.libelle);
  final montant = TextEditingController(text: depense == null ? '' : formatPoints(depense.montant));
  final beneficiaire = TextEditingController(text: depense?.beneficiaire);
  final reference = TextEditingController(text: depense?.reference);
  var categorie = depense?.categorie ?? categoriesDepenses.first;
  var devise = depense?.devise ?? ecole.devise;
  var mode = depense?.mode ?? 'Espèces';
  final devises = {...ecole.devisesAcceptees, devise}.toList();
  final admin = ref.read(meProvider).isAdmin;

  final ok = await showDialog<String>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(depense == null ? 'Nouvelle dépense' : 'Modifier la dépense'),
        content: SizedBox(
          width: 440,
          child: ListView(shrinkWrap: true, children: [
            TextField(controller: libelle, decoration: const InputDecoration(labelText: 'Objet *', hintText: 'ex. Achat de craies')),
            DropdownButtonFormField<String>(
              initialValue: categorie,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Catégorie'),
              items: [for (final x in categoriesDepenses) DropdownMenuItem(value: x, child: Text(x))],
              onChanged: (v) => setState(() => categorie = v!),
            ),
            if (devises.length > 1) ...[
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [for (final d in devises) ButtonSegment(value: d, label: Text(d))],
                selected: {devise},
                onSelectionChanged: (x) => setState(() => devise = x.first),
              ),
            ],
            TextField(
              controller: montant,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Montant *', suffixText: devise),
            ),
            DropdownButtonFormField<String>(
              initialValue: mode,
              decoration: const InputDecoration(labelText: 'Payé par'),
              items: [for (final x in modesPaiement) DropdownMenuItem(value: x, child: Text(x))],
              onChanged: (v) => setState(() => mode = v!),
            ),
            TextField(controller: beneficiaire, decoration: const InputDecoration(labelText: 'Bénéficiaire (facultatif)')),
            TextField(controller: reference, decoration: const InputDecoration(labelText: 'N° de pièce / facture (facultatif)')),
          ]),
        ),
        actions: [
          if (depense != null && admin)
            TextButton(onPressed: () => Navigator.pop(c, 'supprimer'), child: const Text('Supprimer')),
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(c, 'ok'), child: const Text('Enregistrer')),
        ],
      ),
    ),
  );
  if (ok == null || !context.mounted) return;
  final repo = ref.read(schoolRepoProvider);
  if (ok == 'supprimer') {
    if (await confirmer(context, 'Supprimer cette dépense ?') && context.mounted) {
      await run(context, () => repo.supprimerDepense(depense!.id), succes: 'Dépense supprimée.');
    }
    return;
  }
  final v = double.tryParse(montant.text.replaceAll(',', '.').replaceAll(' ', ''));
  if (libelle.text.trim().isEmpty || v == null || v <= 0) {
    showMessage(context, 'Indiquez l\'objet et un montant valide.', erreur: true);
    return;
  }
  final maintenant = DateTime.now();
  final j = jour ?? maintenant;
  await run(
    context,
    () => repo.enregistrerDepense(Depense(
          id: depense?.id ?? '',
          date: depense?.date ?? DateTime(j.year, j.month, j.day, maintenant.hour, maintenant.minute),
          libelle: libelle.text.trim(),
          montant: v,
          devise: devise,
          categorie: categorie,
          mode: mode,
          beneficiaire: beneficiaire.text.trim(),
          reference: reference.text.trim(),
          saisiPar: depense?.saisiPar ?? ref.read(meProvider).nom,
        )),
    succes: 'Dépense enregistrée.',
  );
}

/// Choix de la période et du format, puis édition du rapport financier.
Future<void> ouvrirRapportFinancier(BuildContext context, WidgetRef ref, Ecole ecole) async {
  final periodes = periodesRapport(ecole.anneeScolaire, DateTime.now());
  var choix = periodes.first;
  final format = await showDialog<String>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: const Text('Rapport financier'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final p in periodes)
            ListTile(
              dense: true,
              leading: Icon(p == choix ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              title: Text(p.nom),
              onTap: () => setState(() => choix = p),
            ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')),
          OutlinedButton(onPressed: () => Navigator.pop(c, 'excel'), child: const Text('Excel')),
          FilledButton(onPressed: () => Navigator.pop(c, 'pdf'), child: const Text('PDF')),
        ],
      ),
    ),
  );
  if (format == null || !context.mounted) return;
  await run(context, () async {
    final repo = ref.read(schoolRepoProvider);
    final sections = rapportFinancier(
      ecole: ecole,
      classes: await ref.read(toutesClassesProvider.future),
      eleves: await repo.eleves().first,
      paiements: await ref.read(paiementsProvider(null).future),
      depenses: await ref.read(depensesProvider.future),
      debut: choix.debut,
      fin: choix.fin,
    );
    final periode = '${choix.nom} — du ${formatDate(choix.debut)} au ${formatDate(choix.fin)}';
    if (format == 'pdf') {
      final bytes = await PdfService.rapportFinancier(ecole: ecole, periode: periode, sections: sections);
      await PdfService.afficher(bytes, 'rapport_financier_${isoDay(choix.debut)}.pdf');
    } else {
      final octets = exporterRapportFinancier(ecole: ecole, periode: periode, sections: sections);
      await remettreFichier(octets, nomFichier('rapport_financier_${isoDay(choix.debut)}.xlsx'), mimeExcel);
    }
  });
}
