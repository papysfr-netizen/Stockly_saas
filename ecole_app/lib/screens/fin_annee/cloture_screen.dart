import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../models/classe.dart';
import '../../models/scolarite.dart';
import '../../providers/providers.dart';
import '../../services/calculs.dart';
import '../../services/fin_annee.dart';
import '../../widgets/common.dart';

/// Clôture de l'année : classes d'accueil, contrôle, puis passage.
class ClotureScreen extends ConsumerStatefulWidget {
  const ClotureScreen({super.key});
  @override
  ConsumerState<ClotureScreen> createState() => _ClotureScreenState();
}

class _ClotureScreenState extends ConsumerState<ClotureScreen> {
  final Map<String, String?> _cibles = {};
  final _nouvelle = TextEditingController();
  bool _enCours = false;

  @override
  Widget build(BuildContext context) {
    final ecole = ref.watch(ecoleProvider).valueOrNull;
    final classes = ref.watch(toutesClassesProvider).valueOrNull;
    final eleves = ref.watch(elevesProvider(null)).valueOrNull;
    final delibs = ref.watch(deliberationsProvider).valueOrNull;
    final paiements = ref.watch(paiementsProvider(null)).valueOrNull;
    final enLigne = ref.watch(enLigneProvider).valueOrNull ?? true;
    if (ecole == null || classes == null || eleves == null || delibs == null || paiements == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));
    }
    final annee = ecole.anneeScolaire;
    if (_nouvelle.text.isEmpty) _nouvelle.text = anneeSuivante(annee);
    for (final c in classes) {
      _cibles.putIfAbsent(c.id, () => classeSuivante(c, classes));
    }
    final plan = planPassage(eleves: eleves, classes: classes, deliberations: delibs, cibles: _cibles, annee: annee);
    final frais = {for (final c in classes) c.id: c.fraisScolarite};
    final parEleve = <String, List<Paiement>>{};
    for (final p in paiements) {
      parEleve.putIfAbsent(p.eleveId, () => []).add(p);
    }
    final arrieres = {
      for (final e in eleves) e.id: resteAPayer((frais[e.classeId] ?? 0) + e.arriere, parEleve[e.id] ?? const []),
    };
    final totalArriere = arrieres.values.fold<double>(0, (s, v) => s + v);
    final passent = plan.mouvements.whereType<Passe>().length;
    final redoublent = plan.mouvements.whereType<Redouble>().length;
    final sortent = plan.mouvements.whereType<Sort>().length;
    final theme = Theme.of(context);
    final pret = plan.problemes.isEmpty && enLigne && !_enCours && _nouvelle.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text('Clôturer l\'année $annee')),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Avant de clôturer', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              const Text(
                '• Imprimez les proclamations et les bulletins, et exportez les notes et les finances en Excel.\n'
                '• La clôture archive les notes, présences, absences, paiements et délibérations de l\'année : '
                'les écrans repartent à zéro pour la nouvelle année.\n'
                '• Ce qui reste dû est reporté en arriéré sur chaque élève.\n'
                '• Il faut une connexion internet pendant toute l\'opération.',
              ),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _nouvelle,
          decoration: const InputDecoration(labelText: 'Nouvelle année scolaire', border: OutlineInputBorder()),
          onChanged: (_) => setState(() {}),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
          child: Text('Classe d\'accueil des admis', style: theme.textTheme.titleMedium),
        ),
        Card(
          child: Column(children: [
            for (final c in classes)
              ListTile(
                title: Text(c.nom),
                subtitle: Text(_compte(plan.mouvements, c)),
                trailing: SizedBox(
                  width: 190,
                  child: DropdownButton<String?>(
                    isExpanded: true,
                    value: _cibles[c.id],
                    hint: const Text('Choisir…'),
                    items: [
                      const DropdownMenuItem<String?>(value: '', child: Text('Fin de cycle (sortants)')),
                      for (final x in classes)
                        if (x.id != c.id) DropdownMenuItem<String?>(value: x.id, child: Text(x.nom)),
                    ],
                    onChanged: (v) => setState(() => _cibles[c.id] = v),
                  ),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Bilan', style: theme.textTheme.titleMedium),
              Text('$passent passent en classe supérieure · $redoublent redoublent · $sortent quittent l\'école'),
              Text('Arriérés reportés : ${formatMontant(totalArriere, devise: ecole.devise)} '
                  '(${arrieres.values.where((v) => v > 0).length} élève(s))'),
            ]),
          ),
        ),
        if (plan.problemes.isNotEmpty)
          Card(
            color: theme.colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('À régler avant de clôturer :', style: TextStyle(fontWeight: FontWeight.bold)),
                for (final p in plan.problemes) Text('• $p'),
              ]),
            ),
          ),
        if (!enLigne)
          const Card(child: ListTile(leading: Icon(Icons.cloud_off), title: Text('Connexion internet nécessaire.'))),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: pret ? () => _cloturer(annee, plan.mouvements, arrieres) : null,
          icon: const Icon(Icons.event_available),
          label: Text('Clôturer $annee et passer à ${_nouvelle.text.trim()}'),
        ),
      ]),
    );
  }

  String _compte(List<Mouvement> mouvements, Classe c) {
    final m = mouvements.where((x) => x.eleve.classeId == c.id);
    return '${m.whereType<Passe>().length} admis · ${m.whereType<Redouble>().length} redoublent'
        ' · ${m.whereType<Sort>().length} sortent';
  }

  Future<void> _cloturer(String annee, List<Mouvement> mouvements, Map<String, double> arrieres) async {
    final nouvelle = _nouvelle.text.trim();
    final saisie = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Clôturer l\'année ?'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Les élèves changeront de classe et les données de $annee seront archivées. '
              'On ne peut pas annuler cette opération depuis l\'application.'),
          const SizedBox(height: 12),
          const Text('Pour confirmer, tapez CLÔTURER :'),
          TextField(controller: saisie, autofocus: true),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
          FilledButton(
            onPressed: () => Navigator.pop(c, saisie.text.trim().toUpperCase().replaceAll('Ô', 'O') == 'CLOTURER'),
            child: const Text('Clôturer'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _enCours = true);
    final etape = ValueNotifier('Préparation…');
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Row(children: [
          const CircularProgressIndicator(),
          const SizedBox(width: 16),
          Expanded(child: ValueListenableBuilder(valueListenable: etape, builder: (_, v, __) => Text(v))),
        ]),
      ),
    );
    try {
      await ref.read(schoolRepoProvider).cloturerAnnee(
            annee: annee,
            nouvelleAnnee: nouvelle,
            mouvements: mouvements,
            arrieres: arrieres,
            progression: (e) => etape.value = e,
          );
      if (!mounted) return;
      Navigator.pop(context); // progression
      await showDialog(
        context: context,
        builder: (c) => AlertDialog(
          title: Text('Bienvenue en $nouvelle'),
          content: Text('L\'année $annee est clôturée et archivée. Les élèves sont dans leurs nouvelles classes.'),
          actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('OK'))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context);
      setState(() => _enCours = false);
      showMessage(context, 'Clôture interrompue : $e. Relancez-la : elle reprendra où elle s\'est arrêtée.', erreur: true);
    }
  }
}
