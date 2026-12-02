import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/evaluation.dart';
import '../../models/classe.dart';
import '../../models/deliberation.dart';
import '../../providers/providers.dart';
import '../../services/fin_annee.dart';
import '../../widgets/common.dart';
import '../archives/archives_screen.dart';
import 'cloture_screen.dart';
import 'deliberation_screen.dart';

/// Fin d'année : délibération de chaque classe, repêchage, puis clôture.
class FinAnneeScreen extends ConsumerWidget {
  const FinAnneeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(toutesClassesProvider).valueOrNull;
    final eleves = ref.watch(elevesProvider(null)).valueOrNull;
    final delibs = ref.watch(deliberationsProvider).valueOrNull;
    final annee = ref.watch(ecoleProvider).valueOrNull?.anneeScolaire ?? '';
    if (classes == null || eleves == null || delibs == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final theme = Theme.of(context);
    final etats = {
      for (final c in classes)
        c.id: etatDeliberation(delibs[c.id], [for (final e in eleves) if (e.classeId == c.id) e.id]),
    };
    final pretes = etats.values.where((e) => e == EtatDeliberation.terminee).length;

    return ListView(padding: const EdgeInsets.all(12), children: [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Fin de l\'année $annee', style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            const Text(
              '1. Délibérez chaque classe : l\'application propose une décision par élève (admis, repêchage, '
              'ajourné), le conseil de classe la confirme ou la change.\n'
              '2. Secondaire : saisissez les notes des examens de repêchage, puis la 2e délibération.\n'
              '3. Imprimez la proclamation, puis clôturez l\'année : les admis passent en classe supérieure, '
              'les ajournés redoublent, les finalistes sortent, et les données de l\'année sont archivées.',
            ),
            const SizedBox(height: 6),
            Text('Calendrier officiel (secondaire) : 1re délibération le 10 juin, repêchage les 15 et 16 juin, '
                '2e délibération le 18 juin, proclamation le 2 juillet 2027.',
                style: theme.textTheme.bodySmall),
          ]),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
        child: Text('Délibérations ($pretes / ${classes.length} classes terminées)', style: theme.textTheme.titleMedium),
      ),
      Card(
        child: Column(children: [
          for (final c in classes)
            ListTile(
              title: Text(c.nom),
              subtitle: Text(_resume(delibs[c.id], eleves.where((e) => e.classeId == c.id).length)),
              trailing: _Etat(etats[c.id]!),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DeliberationScreen(classe: c))),
            ),
          if (classes.isEmpty) const ListTile(title: Text('Aucune classe.')),
        ]),
      ),
      const SizedBox(height: 12),
      Card(
        child: ListTile(
          leading: Icon(Icons.event_available, color: theme.colorScheme.primary),
          title: Text('Clôturer l\'année $annee'),
          subtitle: Text(pretes == classes.length
              ? 'Toutes les classes sont délibérées : vous pouvez passer à ${anneeSuivante(annee)}.'
              : 'Possible quand toutes les classes sont délibérées.'),
          trailing: const Icon(Icons.chevron_right),
          enabled: classes.isNotEmpty,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClotureScreen())),
        ),
      ),
      Card(
        child: ListTile(
          leading: const Icon(Icons.inventory_2_outlined),
          title: const Text('Archives des années passées'),
          subtitle: const Text('Bulletins, proclamations et paiements des années clôturées'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ArchivesScreen())),
        ),
      ),
    ]);
  }

  String _resume(Deliberation? d, int effectif) {
    if (d == null) return '$effectif élève(s) · pas encore délibérée';
    final n = <Decision, int>{};
    for (final x in d.decisions.values) {
      final k = x.effective ?? Decision.repechage;
      n[k] = (n[k] ?? 0) + 1;
    }
    return [
      '$effectif élève(s)',
      for (final dec in Decision.values)
        if ((n[dec] ?? 0) > 0) '${n[dec]} ${dec.court.toLowerCase()}',
    ].join(' · ');
  }
}

class _Etat extends StatelessWidget {
  const _Etat(this.etat);
  final EtatDeliberation etat;
  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final (texte, couleur) = switch (etat) {
      EtatDeliberation.aFaire => ('À délibérer', s.error),
      EtatDeliberation.repechageEnCours => ('Repêchage', s.tertiary),
      EtatDeliberation.terminee => ('Terminée', Colors.green),
    };
    return Chip(label: Text(texte, style: TextStyle(color: couleur, fontSize: 12)), visualDensity: VisualDensity.compact);
  }
}

/// Cycles avec repêchage (calendrier officiel).
bool avecRepechage(Classe c) => c.cycle == Cycle.secondaire;

/// Raccourci commun aux écrans de fin d'année.
Future<void> enregistrer(BuildContext context, WidgetRef ref, Deliberation d) =>
    run(context, () => ref.read(schoolRepoProvider).enregistrerDeliberation(d), succes: 'Délibération enregistrée.');
