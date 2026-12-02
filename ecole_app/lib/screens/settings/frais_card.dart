import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../services/calculs.dart' show formatPoints;
import '../../models/ecole.dart';
import '../../models/frais.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

/// Taux du jour : direction et secrétariat (caisse).
class TauxDuJour extends ConsumerWidget {
  const TauxDuJour({super.key, required this.ecole, this.dense = false});
  final Ecole ecole;
  final bool dense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final autre = ecole.devise == 'CDF' ? 'USD' : 'CDF';
    if (!devisesRdc.contains(ecole.devise)) return const SizedBox.shrink();
    final taux = ecole.tauxCdf;
    return ListTile(
      dense: dense,
      contentPadding: dense ? EdgeInsets.zero : null,
      leading: const Icon(Icons.currency_exchange),
      title: Text(taux > 0
          ? 'Taux du jour : 1 USD = ${NumberFormat('#,##0.##', 'fr_FR').format(taux)} CDF'
          : 'Paiements en $autre désactivés'),
      subtitle: Text(taux > 0
          ? 'Les versements en $autre sont convertis en ${ecole.devise} à ce taux.'
          : 'Indiquez le taux du jour pour accepter aussi les paiements en $autre.'),
      trailing: TextButton(onPressed: () => _modifier(context, ref), child: Text(taux > 0 ? 'Modifier' : 'Activer')),
    );
  }

  Future<void> _modifier(BuildContext context, WidgetRef ref) async {
    final t = TextEditingController(text: ecole.tauxCdf > 0 ? formatPoints(ecole.tauxCdf) : '');
    final v = await showDialog<double>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Taux du jour'),
        content: TextField(
          controller: t,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Francs congolais pour 1 dollar', hintText: 'ex. 2850', suffixText: 'CDF'),
        ),
        actions: [
          if (ecole.tauxCdf > 0)
            TextButton(onPressed: () => Navigator.pop(c, 0.0), child: const Text('Désactiver')),
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')),
          FilledButton(
            onPressed: () => Navigator.pop(c, double.tryParse(t.text.replaceAll(',', '.').replaceAll(' ', ''))),
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
    if (v == null || v < 0 || !context.mounted) return;
    await run(context, () => ref.read(schoolRepoProvider).majFrais(tauxCdf: v), succes: 'Taux enregistré.');
  }
}

/// Paramètres (direction) : rubriques de frais et taux du jour.
class FraisCard extends ConsumerWidget {
  const FraisCard({super.key, required this.ecole});
  final Ecole ecole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final rubriques = ecole.rubriques;
    final d = DateFormat('d MMM yyyy', 'fr_FR');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Frais scolaires', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text(
            'Catégories de frais avec leur date limite : chaque classe a un montant par catégorie '
            '(Classes → modifier). Les paiements sont suivis catégorie par catégorie, et les retards signalés.',
          ),
          TauxDuJour(ecole: ecole, dense: true),
          const Divider(),
          if (rubriques.isEmpty)
            Wrap(spacing: 8, runSpacing: 8, children: [
              FilledButton.icon(
                onPressed: () {
                  final debut = int.tryParse(ecole.anneeScolaire.split('-').first) ?? DateTime.now().year;
                  run(context, () => ref.read(schoolRepoProvider).majFrais(rubriques: rubriquesModele(debut)),
                      succes: 'Catégories créées : indiquez maintenant les montants de chaque classe.');
                },
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Utiliser le modèle RDC'),
              ),
              OutlinedButton.icon(
                onPressed: () => _editer(context, ref, null),
                icon: const Icon(Icons.add),
                label: const Text('Ajouter une catégorie'),
              ),
            ])
          else ...[
            for (final r in rubriques)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(r.nom),
                subtitle: Text(r.echeance == null ? 'Sans date limite' : 'À payer avant le ${d.format(r.echeance!)}'),
                onTap: () => _editer(context, ref, r),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    if (await confirmer(context, 'Supprimer la catégorie « ${r.nom} » ?') && context.mounted) {
                      await run(context, () => ref
                          .read(schoolRepoProvider)
                          .majFrais(rubriques: [for (final x in rubriques) if (x.id != r.id) x]));
                    }
                  },
                ),
              ),
            TextButton.icon(
              onPressed: () => _editer(context, ref, null),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter une catégorie'),
            ),
          ],
        ]),
      ),
    );
  }

  Future<void> _editer(BuildContext context, WidgetRef ref, Rubrique? r) async {
    final nom = TextEditingController(text: r?.nom);
    DateTime? echeance = r?.echeance;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setState) => AlertDialog(
          title: Text(r == null ? 'Nouvelle catégorie de frais' : 'Modifier la catégorie'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
                controller: nom,
                decoration: const InputDecoration(labelText: 'Nom', hintText: 'ex. Frais connexes, Uniforme')),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(echeance == null
                  ? 'Pas de date limite'
                  : 'Date limite : ${DateFormat('d MMMM yyyy', 'fr_FR').format(echeance!)}'),
              trailing: Wrap(children: [
                if (echeance != null)
                  IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => echeance = null)),
                IconButton(
                  icon: const Icon(Icons.event),
                  onPressed: () async {
                    final d = await showDatePicker(
                      context: c,
                      initialDate: echeance ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2040),
                    );
                    if (d != null) setState(() => echeance = d);
                  },
                ),
              ]),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Enregistrer')),
          ],
        ),
      ),
    );
    if (ok != true || nom.text.trim().isEmpty || !context.mounted) return;
    final nouvelle = Rubrique(
      id: r?.id ?? 'r${DateTime.now().millisecondsSinceEpoch.toRadixString(36)}',
      nom: nom.text.trim(),
      echeance: echeance,
    );
    final liste = [for (final x in ecole.rubriques) x.id == nouvelle.id ? nouvelle : x];
    if (r == null) liste.add(nouvelle);
    await run(context, () => ref.read(schoolRepoProvider).majFrais(rubriques: liste));
  }
}
