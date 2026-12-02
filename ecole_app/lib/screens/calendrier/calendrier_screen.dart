import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/calendrier_rdc.dart';
import '../../core/evaluation.dart';
import '../../providers/providers.dart';

/// Cycles enseignés dans l'école (vide tant qu'aucune classe n'existe).
final cyclesEcoleProvider = Provider<Set<Cycle>>((ref) =>
    {for (final c in ref.watch(toutesClassesProvider).valueOrNull ?? const []) c.cycle});

String _dates(Evenement e) {
  final j = DateFormat('EEE d MMM', 'fr_FR');
  if (e.debut == e.fin) return j.format(e.debut);
  final memeMois = e.debut.month == e.fin.month && e.debut.year == e.fin.year;
  return memeMois
      ? 'du ${e.debut.day} au ${DateFormat('d MMM', 'fr_FR').format(e.fin)}'
      : 'du ${DateFormat('d MMM', 'fr_FR').format(e.debut)} au ${DateFormat('d MMM yyyy', 'fr_FR').format(e.fin)}';
}

IconData _icone(TypeEvenement t) => switch (t) {
      TypeEvenement.periode => Icons.date_range,
      TypeEvenement.examen => Icons.edit_document,
      TypeEvenement.proclamation => Icons.campaign_outlined,
      TypeEvenement.conge => Icons.beach_access_outlined,
      TypeEvenement.ferie => Icons.flag_outlined,
      TypeEvenement.evenement => Icons.event_outlined,
    };

Color _couleur(BuildContext context, TypeEvenement t) {
  final s = Theme.of(context).colorScheme;
  return switch (t) {
    TypeEvenement.examen => s.error,
    TypeEvenement.proclamation => s.tertiary,
    TypeEvenement.conge || TypeEvenement.ferie => Colors.teal,
    _ => s.primary,
  };
}

String _cyclesTexte(Evenement e) =>
    e.cycles.isEmpty ? '' : ' · ${e.cycles.map((c) => c.label).join(', ')}';

/// « 2e période (Maternelle, Primaire, Secondaire) » plutôt que trois fois.
String _regrouper(List<Evenement> periodes) {
  final parTitre = <String, List<Evenement>>{};
  for (final p in periodes) {
    parTitre.putIfAbsent(p.titre, () => []).add(p);
  }
  return parTitre.entries.map((e) {
    final cycles = [for (final p in e.value) ...p.cycles.map((c) => c.label)];
    return cycles.isEmpty ? e.key : '${e.key} (${cycles.join(', ')})';
  }).join(' ; ');
}

/// Carte « Calendrier scolaire » : période en cours et prochaines étapes.
class ProchainesEtapesCard extends ConsumerWidget {
  const ProchainesEtapesCard({super.key, this.onVoirTout});
  final VoidCallback? onVoirTout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jour = ref.watch(horlogeProvider)();
    final cycles = ref.watch(cyclesEcoleProvider);
    final theme = Theme.of(context);
    if (!calendrierAJour(jour)) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.event_busy),
          title: Text('Calendrier scolaire'),
          subtitle: Text("Le calendrier de la nouvelle année n'est pas encore intégré à l'application."),
        ),
      );
    }
    final e = prochainesEtapes(cycles, jour);
    String dans(Evenement x) {
      final n = x.joursAvant(jour);
      return n == 1 ? 'demain' : 'dans $n jours';
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.event_note, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Expanded(child: Text('Calendrier scolaire $anneeCalendrier', style: theme.textTheme.titleMedium)),
            if (onVoirTout != null) TextButton(onPressed: onVoirTout, child: const Text('Voir tout')),
          ]),
          if (e.periodes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'En cours : ${_regrouper(e.periodes)}',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          for (final x in e.aujourdhui)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(_icone(x.type), color: _couleur(context, x.type)),
              title: Text(x.titre, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("En cours · ${_dates(x)}${_cyclesTexte(x)}"),
            ),
          for (final x in e.prochains)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(_icone(x.type), color: _couleur(context, x.type)),
              title: Text(x.titre),
              subtitle: Text('${_dates(x)} · ${dans(x)}${_cyclesTexte(x)}'),
            ),
        ]),
      ),
    );
  }
}

/// Calendrier scolaire officiel complet, mois par mois.
class CalendrierScreen extends ConsumerStatefulWidget {
  const CalendrierScreen({super.key});
  @override
  ConsumerState<CalendrierScreen> createState() => _CalendrierScreenState();
}

class _CalendrierScreenState extends ConsumerState<CalendrierScreen> {
  Set<Cycle>? _cycles;
  bool _passes = false;

  @override
  Widget build(BuildContext context) {
    final jour = ref.watch(horlogeProvider)();
    final ecole = ref.watch(cyclesEcoleProvider);
    final cycles = _cycles ?? ecole;
    final tous = calendrierPour(cycles);
    final visibles = [for (final e in tous) if (_passes || !e.estPasse(jour)) e];
    final parMois = <String, List<Evenement>>{};
    for (final e in visibles) {
      parMois.putIfAbsent(DateFormat('MMMM yyyy', 'fr_FR').format(e.debut), () => []).add(e);
    }
    final theme = Theme.of(context);

    return ListView(padding: const EdgeInsets.all(12), children: [
      Text('Calendrier officiel du ministère de l\'Éducation (MINEDU-NC) — année $anneeCalendrier.',
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
      const SizedBox(height: 8),
      Wrap(spacing: 6, runSpacing: 4, children: [
        for (final c in Cycle.values)
          FilterChip(
            label: Text(c.label),
            selected: cycles.isEmpty || cycles.contains(c),
            onSelected: (v) => setState(() {
              final base = cycles.isEmpty ? Cycle.values.toSet() : {...cycles};
              v ? base.add(c) : base.remove(c);
              _cycles = base.isEmpty ? {c} : base;
            }),
          ),
        FilterChip(
          label: const Text('Afficher ce qui est passé'),
          selected: _passes,
          onSelected: (v) => setState(() => _passes = v),
        ),
      ]),
      for (final m in parMois.entries) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
          child: Text('${m.key[0].toUpperCase()}${m.key.substring(1)}', style: theme.textTheme.titleMedium),
        ),
        Card(
          child: Column(children: [
            for (final e in m.value)
              ListTile(
                dense: true,
                enabled: !e.estPasse(jour),
                tileColor: e.enCours(jour) ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5) : null,
                leading: Icon(_icone(e.type), color: _couleur(context, e.type)),
                title: Text(e.titre),
                subtitle: Text('${_dates(e)} · ${e.type.label}${_cyclesTexte(e)}${e.enCours(jour) ? ' · en cours' : ''}'),
              ),
          ]),
        ),
      ],
      const SizedBox(height: 12),
      TextButton.icon(
        onPressed: () => launchUrl(Uri.parse(sourceCalendrier), mode: LaunchMode.externalApplication),
        icon: const Icon(Icons.public),
        label: const Text('Calendrier officiel sur le site du ministère'),
      ),
    ]);
  }
}
