import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/evaluation.dart';
import '../../core/format.dart';
import '../../models/classe.dart';
import '../../models/deliberation.dart';
import '../../models/eleve.dart';
import '../../models/scolarite.dart';
import '../../providers/providers.dart';
import '../../services/calculs.dart';
import '../../services/fin_annee.dart';
import '../../services/pdf_service.dart';
import '../../services/suivi_absences.dart';
import '../../widgets/common.dart';

final _anneesProvider = FutureProvider.autoDispose<List<String>>((ref) => ref.watch(schoolRepoProvider).anneesArchivees());

/// Années clôturées : bulletins, proclamations et paiements d'une année passée.
class ArchivesScreen extends ConsumerWidget {
  const ArchivesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Archives')),
      body: AsyncView(ref.watch(_anneesProvider), (List<String> annees) {
        if (annees.isEmpty) {
          return const EmptyState("Aucune année archivée. Les archives apparaissent après la clôture d'une année (Fin d'année).",
              icon: Icons.inventory_2_outlined);
        }
        return ListView(padding: const EdgeInsets.all(12), children: [
          for (final a in annees)
            Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined),
                title: Text('Année scolaire $a'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _Annee(annee: a))),
              ),
            ),
        ]);
      }),
    );
  }
}

class _Annee extends ConsumerWidget {
  const _Annee({required this.annee});
  final String annee;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[];
    return Scaffold(
      appBar: AppBar(title: Text('Archives $annee')),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(4, 0, 4, 8),
          child: Text('Choisissez la classe dans laquelle étaient les élèves cette année-là.'),
        ),
        Card(
          child: Column(children: [
            for (final c in classes)
              ListTile(
                title: Text(c.nom),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _ClasseArchivee(annee: annee, classe: c))),
              ),
          ]),
        ),
      ]),
    );
  }
}

class _ClasseArchivee extends ConsumerStatefulWidget {
  const _ClasseArchivee({required this.annee, required this.classe});
  final String annee;
  final Classe classe;
  @override
  ConsumerState<_ClasseArchivee> createState() => _ClasseArchiveeState();
}

class _ClasseArchiveeState extends ConsumerState<_ClasseArchivee> {
  late final _donnees = _charger();

  Future<({List<Eleve> eleves, Evaluations ev, List<Comportement> comps, Map<String, String> decisions, Deliberation? delib})>
      _charger() async {
    final repo = ref.read(schoolRepoProvider);
    final a = await repo.archiveClasse(widget.annee, widget.classe.id);
    final ids = {for (final n in a.notes) n.eleveId, ...?a.deliberation?.decisions.keys};
    final eleves = await repo.elevesParIds(ids);
    final matieres = await ref.read(matieresProvider(widget.classe.id).future);
    return (
      eleves: eleves,
      ev: Evaluations(a.notes),
      comps: a.comportements,
      decisions: {
        for (final e in (a.deliberation?.decisions ?? const {}).entries) e.key: libelleDecision(e.value, matieres),
      },
      delib: a.deliberation,
    );
  }

  @override
  Widget build(BuildContext context) {
    final classe = widget.classe;
    final systeme = ref.watch(systemeProvider);
    final matieres = ref.watch(matieresProvider(classe.id)).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: Text('${classe.nom} — ${widget.annee}')),
      body: FutureBuilder(
        future: _donnees,
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Erreur : ${snap.error}'));
          if (!snap.hasData || matieres == null) return const Center(child: CircularProgressIndicator());
          final d = snap.data!;
          if (d.eleves.isEmpty) return const EmptyState('Aucune note archivée pour cette classe cette année-là.');
          final codes = [for (final p in periodesPour(systeme, classe.cycle)) p.code];
          final res = resultatsClasse(
              systeme: systeme, eleveIds: [for (final e in d.eleves) e.id], matieres: matieres, codes: codes, ev: d.ev);
          final tries = [...d.eleves]..sort((a, b) => (res.rangs[a.id] ?? 9999).compareTo(res.rangs[b.id] ?? 9999));
          final ecole = ref.read(ecoleProvider).value!.copyWith(anneeScolaire: widget.annee);

          Future<void> bulletin(Eleve e) async {
            final abs = await ref.read(schoolRepoProvider).archiveAbsences(widget.annee, e.id);
            final bytes = await PdfService.bulletin(
              ecole: ecole,
              eleve: e,
              classe: classe,
              matieres: matieres,
              eleveIds: [for (final x in d.eleves) x.id],
              ev: d.ev,
              comportements: d.comps.where((c) => c.eleveId == e.id).toList(),
              absences: bilan(abs),
              decision: d.delib?.decisions[e.id],
            );
            await PdfService.afficher(bytes, 'bulletin_${e.matricule}_${widget.annee}.pdf');
          }

          Future<void> proclamation() async {
            final bytes = await PdfService.proclamation(
              ecole: ecole,
              classe: classe,
              titre: 'Proclamation des résultats',
              lignes: [
                for (final e in tries)
                  (eleve: e, pourcentage: res.scores[e.id], place: res.rangs[e.id], decision: d.decisions[e.id] ?? 'Non délibéré'),
              ],
            );
            await PdfService.afficher(bytes, 'proclamation_${classe.nom}_${widget.annee}.pdf');
          }

          return ListView(padding: const EdgeInsets.all(12), children: [
            OutlinedButton.icon(
              onPressed: () => run(context, proclamation),
              icon: const Icon(Icons.print_outlined),
              label: const Text('Proclamation (PDF)'),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(children: [
                for (final e in tries)
                  ListTile(
                    title: Text(e.nomComplet),
                    subtitle: Text([
                      if (res.scores[e.id] != null) formatScore(systeme, res.scores[e.id]),
                      if (res.rangs[e.id] != null) 'place ${res.rangs[e.id]}',
                      if (d.decisions[e.id] != null) d.decisions[e.id]!,
                    ].join(' · ')),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(
                        tooltip: 'Bulletin',
                        icon: const Icon(Icons.picture_as_pdf_outlined),
                        onPressed: () => run(context, () => bulletin(e)),
                      ),
                      IconButton(
                        tooltip: 'Paiements',
                        icon: const Icon(Icons.payments_outlined),
                        onPressed: () => _paiements(context, e),
                      ),
                    ]),
                  ),
              ]),
            ),
          ]);
        },
      ),
    );
  }

  Future<void> _paiements(BuildContext context, Eleve e) async {
    final liste = await ref.read(schoolRepoProvider).archivePaiements(widget.annee, eleveId: e.id);
    final devise = ref.read(ecoleProvider).value!.devise;
    if (!context.mounted) return;
    await showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Paiements ${widget.annee} — ${e.prenom}'),
        content: SizedBox(
          width: 420,
          child: liste.isEmpty
              ? const Text('Aucun paiement archivé.')
              : ListView(shrinkWrap: true, children: [
                  for (final p in liste)
                    ListTile(
                      dense: true,
                      title: Text(formatMontant(p.montant, devise: devise)),
                      subtitle: Text('${formatDate(p.date)} · ${p.motif} · ${p.mode} · ${p.recuNumero}'),
                    ),
                  const Divider(),
                  Text('Total : ${formatMontant(liste.fold<double>(0, (s, p) => s + p.montant), devise: devise)}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ]),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Fermer'))],
      ),
    );
  }
}
