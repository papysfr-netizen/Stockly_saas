import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/evaluation.dart';
import '../../models/classe.dart';
import '../../models/deliberation.dart';
import '../../models/eleve.dart';
import '../../providers/providers.dart';
import '../../services/calculs.dart';
import '../../services/fin_annee.dart';
import '../../services/pdf_service.dart';
import '../../widgets/common.dart';
import 'fin_annee_screen.dart';

/// Délibération d'une classe : décision par élève, repêchage, proclamation.
class DeliberationScreen extends ConsumerStatefulWidget {
  const DeliberationScreen({super.key, required this.classe});
  final Classe classe;
  @override
  ConsumerState<DeliberationScreen> createState() => _DeliberationScreenState();
}

class _DeliberationScreenState extends ConsumerState<DeliberationScreen> {
  Map<String, DecisionEleve>? _decisions; // copie de travail
  bool _modifie = false;

  @override
  Widget build(BuildContext context) {
    final classe = widget.classe;
    final me = ref.watch(meProvider);
    final systeme = ref.watch(systemeProvider);
    final matieres = ref.watch(matieresProvider(classe.id)).valueOrNull;
    final eleves = ref.watch(elevesProvider(classe.id)).valueOrNull;
    final notes = ref.watch(notesClasseProvider(classe.id)).valueOrNull;
    final delibs = ref.watch(deliberationsProvider).valueOrNull;
    if (matieres == null || eleves == null || notes == null || delibs == null) {
      return Scaffold(appBar: AppBar(title: Text(classe.nom)), body: const Center(child: CircularProgressIndicator()));
    }
    final annee = ref.watch(ecoleProvider).valueOrNull?.anneeScolaire ?? '';
    final ev = Evaluations(notes);
    final periodes = periodesPour(systeme, classe.cycle);
    final codes = [for (final p in periodes) p.code];
    final res = resultatsClasse(
        systeme: systeme, eleveIds: [for (final e in eleves) e.id], matieres: matieres, codes: codes, ev: ev);
    final tries = [...eleves]..sort((a, b) {
        final r = (res.rangs[a.id] ?? 9999).compareTo(res.rangs[b.id] ?? 9999);
        return r != 0 ? r : a.nomComplet.compareTo(b.nomComplet);
      });
    final derniere = periodes.last.code;
    final incomplets = eleves.where((e) => !matieres.any((m) => ev.de(e.id, m.id, derniere) != null)).length;
    final noms = {for (final m in matieres) m.id: m.nom};
    // Repêchage : examen noté sur le double des maxima d'une période.
    final surRepechage = {for (final m in matieres) m.id: m.maxima * 2};
    final maternelle = classe.cycle == Cycle.maternelle;

    DecisionEleve? proposition(Eleve e) => proposerDecision(
          classe.cycle,
          res.scores[e.id],
          [
            for (final m in branchesEchouees(systeme: systeme, eleveId: e.id, matieres: matieres, codes: codes, ev: ev))
              m.id,
          ],
        );

    final enregistrees = delibs[classe.id]?.decisions ?? const {};
    final decisions = _decisions ??= {...enregistrees};
    final admin = me.isAdmin;

    void changer(String id, DecisionEleve d) => setState(() {
          decisions[id] = d;
          _modifie = true;
        });

    void toutProposer() {
      setState(() {
        for (final e in eleves) {
          final p = proposition(e);
          if (decisions[e.id] == null && p != null) decisions[e.id] = p;
        }
        _modifie = true;
      });
    }

    Future<void> sauver() async {
      await enregistrer(context, ref, Deliberation(classeId: classe.id, annee: annee, decisions: {
        for (final e in eleves)
          if (decisions[e.id] case final d?) e.id: d,
      }));
      if (mounted) setState(() => _modifie = false);
    }

    Future<void> proclamation() async {
      final ecole = ref.read(ecoleProvider).value!;
      final bytes = await PdfService.proclamation(
        ecole: ecole,
        classe: classe,
        titre: 'Proclamation des résultats',
        lignes: [
          for (final e in tries)
            (
              eleve: e,
              pourcentage: res.scores[e.id],
              place: res.rangs[e.id],
              decision: decisions[e.id] == null ? 'Non délibéré' : libelleDecision(decisions[e.id]!, matieres),
            ),
        ],
      );
      await PdfService.afficher(bytes, 'proclamation_${classe.nom}_$annee.pdf');
    }

    return PopScope(
      canPop: !_modifie,
      onPopInvokedWithResult: (popped, _) async {
        if (popped) return;
        if (await confirmer(context, 'Quitter sans enregistrer les décisions ?') && context.mounted) {
          setState(() => _modifie = false);
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Délibération — ${classe.nom}'), actions: [
          IconButton(tooltip: 'Proclamation (PDF)', icon: const Icon(Icons.print_outlined), onPressed: proclamation),
        ]),
        floatingActionButton: admin && _modifie
            ? FloatingActionButton.extended(onPressed: sauver, icon: const Icon(Icons.save), label: const Text('Enregistrer'))
            : null,
        body: ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
          if (incomplets > 0)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  '$incomplets élève(s) sans note à la dernière période (${periodes.last.label}) : '
                  'les pourcentages ne portent que sur les notes déjà saisies.',
                ),
              ),
            ),
          if (admin)
            Wrap(spacing: 8, children: [
              OutlinedButton.icon(
                onPressed: toutProposer,
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Appliquer les décisions proposées'),
              ),
            ]),
          if (!admin)
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Seule la direction enregistre les décisions du conseil de classe.'),
            ),
          const SizedBox(height: 8),
          for (final e in tries)
            _CarteEleve(
              eleve: e,
              place: res.rangs[e.id],
              effectif: eleves.length,
              pourcentage: maternelle ? null : res.scores[e.id],
              proposition: proposition(e),
              decision: decisions[e.id],
              noms: noms,
              surRepechage: surRepechage,
              repechagePossible: avecRepechage(classe),
              modifiable: admin,
              onChange: (d) => changer(e.id, d),
            ),
        ]),
      ),
    );
  }
}

class _CarteEleve extends StatelessWidget {
  const _CarteEleve({
    required this.eleve,
    required this.place,
    required this.effectif,
    required this.pourcentage,
    required this.proposition,
    required this.decision,
    required this.noms,
    required this.surRepechage,
    required this.repechagePossible,
    required this.modifiable,
    required this.onChange,
  });
  final Eleve eleve;
  final int? place;
  final int effectif;
  final double? pourcentage;
  final DecisionEleve? proposition;
  final DecisionEleve? decision;
  final Map<String, String> noms;
  final Map<String, double> surRepechage;
  final bool repechagePossible;
  final bool modifiable;
  final ValueChanged<DecisionEleve> onChange;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final d = decision;
    final choix = [
      Decision.admis,
      if (repechagePossible) Decision.repechage,
      Decision.ajourne,
      Decision.abandon,
    ];
    final propose = proposition == null
        ? 'pas de notes'
        : proposition!.decision == Decision.repechage
            ? 'repêchage en ${proposition!.branches.map((b) => noms[b] ?? b).join(', ')}'
            : proposition!.decision.label.toLowerCase();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(eleve.nomComplet, style: theme.textTheme.titleSmall)),
            if (pourcentage != null)
              Text('${pourcentage!.toStringAsFixed(1).replaceAll('.', ',')} %'
                  '${place == null ? '' : ' · ${place == 1 ? '1er' : '${place}e'}/$effectif'}'),
          ]),
          Text('Proposé : $propose', style: theme.textTheme.bodySmall),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final c in choix)
              ChoiceChip(
                label: Text(c.court),
                selected: d?.decision == c,
                onSelected: !modifiable
                    ? null
                    : (_) => onChange(c == Decision.repechage
                        ? DecisionEleve(c, branches: proposition?.branches ?? const [])
                        : DecisionEleve(c)),
              ),
          ]),
          if (d?.decision == Decision.repechage) ...[
            const SizedBox(height: 8),
            Text('Branches à repasser et notes de repêchage :', style: theme.textTheme.bodySmall),
            Wrap(spacing: 6, runSpacing: 4, children: [
              for (final b in noms.keys)
                FilterChip(
                  label: Text(noms[b]!),
                  selected: d!.branches.contains(b),
                  onSelected: !modifiable
                      ? null
                      : (v) {
                          final br = [...d.branches];
                          v ? br.add(b) : br.remove(b);
                          final notes = {...d.notesRepechage}..removeWhere((k, _) => !br.contains(k));
                          final maj = d.copier(branches: br, notesRepechage: notes, effacerFinale: true);
                          onChange(maj.copier(finale: decisionApresRepechage(maj, surRepechage)));
                        },
                ),
            ]),
            for (final b in d!.branches)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(children: [
                  Expanded(child: Text(noms[b] ?? b)),
                  SizedBox(
                    width: 110,
                    child: TextFormField(
                      key: ValueKey('${eleve.id}-$b'),
                      initialValue: d.notesRepechage[b] == null ? '' : formatPoints(d.notesRepechage[b]),
                      enabled: modifiable,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                          isDense: true, suffixText: '/ ${formatPoints(surRepechage[b])}', hintText: 'note'),
                      onChanged: (t) {
                        final v = double.tryParse(t.replaceAll(',', '.'));
                        final sur = surRepechage[b] ?? 0;
                        final notes = {...d.notesRepechage};
                        if (v == null || v < 0 || v > sur) {
                          notes.remove(b);
                        } else {
                          notes[b] = v;
                        }
                        final maj = d.copier(notesRepechage: notes, effacerFinale: true);
                        onChange(maj.copier(finale: decisionApresRepechage(maj, surRepechage)));
                      },
                    ),
                  ),
                ]),
              ),
            const SizedBox(height: 6),
            Row(children: [
              const Text('Après repêchage : '),
              for (final f in [Decision.admis, Decision.ajourne])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(f.court),
                    selected: d.finale == f,
                    onSelected: modifiable ? (_) => onChange(d.copier(finale: f)) : null,
                  ),
                ),
              if (d.finale == null) Text('à trancher', style: TextStyle(color: theme.colorScheme.error)),
            ]),
          ],
        ]),
      ),
    );
  }
}
