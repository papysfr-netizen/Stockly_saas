import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/evaluation.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/absence_eleve.dart';
import '../../models/classe.dart';
import '../../models/eleve.dart';
import '../../models/scolarite.dart';
import '../../providers/providers.dart';
import '../../services/calculs.dart';
import '../../services/indicateurs.dart';

/// Indicateurs de la direction : réussite, recouvrement et absences par classe.
class IndicateursScreen extends ConsumerWidget {
  const IndicateursScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(toutesClassesProvider).valueOrNull;
    final eleves = ref.watch(elevesProvider(null)).valueOrNull;
    final paiements = ref.watch(paiementsProvider(null)).valueOrNull;
    final absences = ref.watch(absencesAnneeProvider).valueOrNull;
    final systeme = ref.watch(systemeProvider);
    final devise = ref.watch(ecoleProvider).valueOrNull?.devise ?? 'USD';
    if (classes == null || eleves == null || paiements == null || absences == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final lignes = [
      for (final c in classes)
        if (_ind(ref, systeme, c, eleves, paiements, absences) case final i?) i,
    ];
    final enCours = lignes.length < classes.length;
    final attendu = lignes.fold<double>(0, (s, i) => s + i.attendu);
    final encaisse = lignes.fold<double>(0, (s, i) => s + (i.encaisse > i.attendu ? i.attendu : i.encaisse));
    final evalues = lignes.fold<int>(0, (s, i) => s + i.evalues);
    final reussis = lignes.fold<double>(0, (s, i) => s + (i.tauxReussite ?? 0) * i.evalues / 100);
    final abs = lignes.fold<int>(0, (s, i) => s + i.absences);
    final theme = Theme.of(context);
    String pc(double? v) => v == null ? '—' : '${v.toStringAsFixed(1).replaceAll('.', ',')} %';

    return ListView(padding: const EdgeInsets.all(12), children: [
      Text('Année en cours, toutes périodes saisies à ce jour.', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        _Tuile('Réussite', pc(evalues == 0 ? null : reussis * 100 / evalues), '$evalues élèves notés', Icons.school_outlined),
        _Tuile('Recouvrement', pc(attendu == 0 ? null : encaisse * 100 / attendu),
            '${formatMontant(encaisse, devise: devise)} / ${formatMontant(attendu, devise: devise)}', Icons.payments_outlined),
        _Tuile('Absences', '$abs', 'depuis la rentrée · ${eleves.length} élèves', Icons.event_busy_outlined),
      ]),
      if (enCours) const Padding(padding: EdgeInsets.all(8), child: LinearProgressIndicator()),
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
        child: Text('Par classe', style: theme.textTheme.titleMedium),
      ),
      for (final i in lignes)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${i.classe.nom} · ${i.effectif} élèves', style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              if (i.classe.cycle == Cycle.maternelle)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('Évaluée en cotes (A, ECA, NA) : pas de taux de réussite.', style: theme.textTheme.bodySmall),
                )
              else
                _Barre('Réussite', i.tauxReussite, i.moyenne == null ? 'pas encore de notes' : 'moyenne ${formatScore(systeme, i.moyenne)}'),
              _Barre('Recouvrement', i.recouvrement,
                  'reste ${formatMontant((i.attendu - i.encaisse).clamp(0, double.infinity), devise: devise)}'),
              Text(
                'Absences : ${i.absences} (${i.absencesNonJustifiees} non justifiées)'
                '${i.absencesParEleve == null ? '' : ' · ${i.absencesParEleve!.toStringAsFixed(1).replaceAll('.', ',')} par élève'}',
                style: theme.textTheme.bodySmall,
              ),
            ]),
          ),
        ),
    ]);
  }

  IndicateursClasse? _ind(WidgetRef ref, SystemeEvaluation systeme, Classe c, List<Eleve> eleves, List<Paiement> paiements,
      List<AbsenceEleve> absences) {
    final matieres = ref.watch(matieresProvider(c.id)).valueOrNull;
    final notes = ref.watch(notesClasseProvider(c.id)).valueOrNull;
    if (matieres == null || notes == null) return null;
    return indicateursClasse(
        systeme: systeme, classe: c, eleves: eleves, matieres: matieres, notes: notes, paiements: paiements, absences: absences);
  }
}

class _Tuile extends StatelessWidget {
  const _Tuile(this.titre, this.valeur, this.detail, this.icone);
  final String titre, valeur, detail;
  final IconData icone;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 260,
        child: Card(
          child: ListTile(
            leading: Icon(icone, color: Theme.of(context).colorScheme.primary),
            title: Text(valeur, style: Theme.of(context).textTheme.headlineSmall),
            subtitle: Text('$titre\n$detail'),
            isThreeLine: true,
          ),
        ),
      );
}

class _Barre extends StatelessWidget {
  const _Barre(this.titre, this.valeur, this.detail);
  final String titre;
  final double? valeur;
  final String detail;
  @override
  Widget build(BuildContext context) {
    final v = valeur;
    final couleur = v == null
        ? Colors.grey
        : v >= 75
            ? context.etat.succes
            : v >= 50
                ? context.etat.attention
                : Theme.of(context).colorScheme.error;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(titre)),
          Text(v == null ? '—' : '${v.toStringAsFixed(1).replaceAll('.', ',')} %',
              style: TextStyle(fontWeight: FontWeight.bold, color: couleur)),
        ]),
        const SizedBox(height: 3),
        LinearProgressIndicator(value: v == null ? 0 : v / 100, color: couleur, minHeight: 6),
        Text(detail, style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}
