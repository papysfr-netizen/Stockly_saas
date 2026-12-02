import 'package:ecole_app/core/evaluation.dart';
import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/classe.dart';
import 'package:ecole_app/models/deliberation.dart';
import 'package:ecole_app/models/ecole.dart';
import 'package:ecole_app/models/eleve.dart';
import 'package:ecole_app/services/calculs.dart';
import 'package:ecole_app/services/fin_annee.dart';
import 'package:ecole_app/services/pdf_service.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => initializeDateFormatting('fr_FR'));

  test('décision proposée selon le cycle', () {
    expect(proposerDecision(Cycle.secondaire, 62, const ['ma'])!.decision, Decision.repechage);
    expect(proposerDecision(Cycle.secondaire, 62, const ['ma'])!.branches, ['ma']);
    expect(proposerDecision(Cycle.primaire, 62, const ['ca'])!.decision, Decision.admis); // pas de repêchage au primaire
    expect(proposerDecision(Cycle.primaire, 49.9, const [])!.decision, Decision.ajourne);
    expect(proposerDecision(Cycle.secondaire, 70, const [])!.decision, Decision.admis);
    expect(proposerDecision(Cycle.maternelle, null, const [])!.decision, Decision.admis);
    expect(proposerDecision(Cycle.primaire, null, const []), isNull);
    expect(decisionProposee(SystemeEvaluation.rdc, 55, 1, cycle: Cycle.primaire), 'Admis(e) en classe supérieure');
  });

  test('après repêchage : 50 % dans chaque branche repassée', () {
    const sur = {'ma': 100.0, 'ph': 80.0};
    const d = DecisionEleve(Decision.repechage, branches: ['ma', 'ph']);
    expect(decisionApresRepechage(d, sur), isNull);
    expect(decisionApresRepechage(d.copier(notesRepechage: {'ma': 50, 'ph': 40}), sur), Decision.admis);
    expect(decisionApresRepechage(d.copier(notesRepechage: {'ma': 50, 'ph': 39}), sur), Decision.ajourne);
    expect(d.effective, isNull);
    expect(d.copier(finale: Decision.admis).effective, Decision.admis);
    expect(const DecisionEleve(Decision.ajourne).effective, Decision.ajourne);
  });

  test('aller-retour Firestore et état de la délibération', () {
    const d = DecisionEleve(Decision.repechage, branches: ['ma'], notesRepechage: {'ma': 45}, finale: Decision.ajourne);
    final r = DecisionEleve.fromMap(d.toMap());
    expect([r.decision, r.branches, r.notesRepechage, r.finale], [Decision.repechage, ['ma'], {'ma': 45.0}, Decision.ajourne]);
    const delib = Deliberation(classeId: 'c', annee: 'x', decisions: {
      'a': DecisionEleve(Decision.admis),
      'b': DecisionEleve(Decision.repechage, branches: ['ma']),
    });
    expect(etatDeliberation(null, ['a']), EtatDeliberation.aFaire);
    expect(etatDeliberation(delib, ['a', 'b', 'c']), EtatDeliberation.aFaire);
    expect(etatDeliberation(delib, ['a', 'b']), EtatDeliberation.repechageEnCours);
    expect(etatDeliberation(delib, ['a']), EtatDeliberation.terminee);
    expect(libelleDecision(d, const [Matiere(id: 'ma', classeId: 'c', nom: 'Mathématiques')]),
        'Repêchage en Mathématiques → après repêchage : Ajourné(e) — redouble');
  });

  const classes = [
    Classe(id: 'm3', nom: '3e maternelle', cycle: Cycle.maternelle, niveau: '3e maternelle'),
    Classe(id: 'p1', nom: '1re année', cycle: Cycle.primaire, niveau: '1re année'),
    Classe(id: 'p5A', nom: '5e année A', cycle: Cycle.primaire, niveau: '5e année'),
    Classe(id: 'p6A', nom: '6e année A', cycle: Cycle.primaire, niveau: '6e année'),
    Classe(id: 'p6B', nom: '6e année B', cycle: Cycle.primaire, niveau: '6e année'),
    Classe(id: 'h2S', nom: '2e humanité Scientifique', cycle: Cycle.secondaire, niveau: '2e humanité', section: 'Scientifique'),
    Classe(id: 'h3S', nom: '3e humanité Sc', cycle: Cycle.secondaire, niveau: '3e humanité', section: 'Scientifique'),
    Classe(id: 'h3C', nom: '3e humanité Co', cycle: Cycle.secondaire, niveau: '3e humanité', section: 'Commerciale'),
    Classe(id: 'h4S', nom: '4e humanité Sc', cycle: Cycle.secondaire, niveau: '4e humanité', section: 'Scientifique'),
    Classe(id: 'x', nom: 'Classe libre', cycle: Cycle.primaire, niveau: 'Préparatoire'),
  ];

  test("classe d'accueil proposée", () {
    Classe c(String id) => classes.firstWhere((x) => x.id == id);
    expect(classeSuivante(c('m3'), classes), 'p1'); // maternelle → 1re année
    expect(classeSuivante(c('p5A'), classes), 'p6A'); // même lettre
    expect(classeSuivante(c('p6A'), classes), ''); // pas de 7e : sortants
    expect(classeSuivante(c('h2S'), classes), 'h3S'); // même section
    expect(classeSuivante(c('h4S'), classes), ''); // fin des humanités
    expect(classeSuivante(c('x'), classes), isNull); // niveau inconnu : à choisir
    expect(anneeSuivante('2026-2027'), '2027-2028');
  });

  test('plan de passage : mouvements et problèmes', () {
    Eleve e(String id, String classe) => Eleve(id: id, matricule: id, nom: id, prenom: '', classeId: classe);
    final eleves = [e('a', 'p5A'), e('b', 'p5A'), e('c', 'p6A'), e('d', 'h2S'), e('f', 'h2S')];
    final delibs = {
      'p5A': const Deliberation(classeId: 'p5A', annee: '', decisions: {
        'a': DecisionEleve(Decision.admis),
        'b': DecisionEleve(Decision.ajourne),
      }),
      'p6A': const Deliberation(classeId: 'p6A', annee: '', decisions: {'c': DecisionEleve(Decision.admis)}),
      'h2S': const Deliberation(classeId: 'h2S', annee: '', decisions: {
        'd': DecisionEleve(Decision.repechage, branches: ['ma']),
        'f': DecisionEleve(Decision.abandon),
      }),
    };
    final cibles = {'p5A': 'p6A', 'p6A': '', 'h2S': 'h3S'};
    var r = planPassage(eleves: eleves, classes: classes, deliberations: delibs, cibles: cibles, annee: '2026-2027');
    expect(r.problemes.single, contains('2e humanité'));
    expect(r.mouvements.length, 4);

    delibs['h2S'] = const Deliberation(classeId: 'h2S', annee: '', decisions: {
      'd': DecisionEleve(Decision.repechage, branches: ['ma'], finale: Decision.admis),
      'f': DecisionEleve(Decision.abandon),
    });
    r = planPassage(eleves: eleves, classes: classes, deliberations: delibs, cibles: cibles, annee: '2026-2027');
    expect(r.problemes, isEmpty);
    final m = {for (final x in r.mouvements) x.eleve.id: x};
    expect((m['a'] as Passe).vers, 'p6A');
    expect(m['b'], isA<Redouble>());
    expect((m['c'] as Sort).motif, 'Fin de cycle 2026-2027');
    expect((m['d'] as Passe).vers, 'h3S');
    expect((m['f'] as Sort).motif, 'Abandon 2026-2027');

    r = planPassage(eleves: eleves, classes: classes, deliberations: delibs, cibles: {...cibles, 'p5A': null}, annee: 'x');
    expect(r.problemes.single, contains("classe d'accueil"));
  });

  test("clôture : passage, arriérés, archivage, nouvelle année, reprise", () async {
    final db = FakeFirebaseFirestore();
    final e = db.collection('ecoles').doc('e');
    await e.set({'nom': 'École', 'anneeScolaire': '2026-2027'});
    for (final (id, c) in [('a', 'p5A'), ('b', 'p5A'), ('c', 'p6A')]) {
      await e.collection('eleves').doc(id).set({'nom': id, 'classeId': c, 'actif': true});
    }
    await e.collection('notes').doc('a_fr_P1').set({'eleveId': 'a', 'valeur': 8, 'sur': 10});
    await e.collection('paiements').doc('p1').set({'eleveId': 'a', 'montant': 100});
    await e.collection('deliberations').doc('p5A').set({'annee': '2026-2027', 'decisions': {}});
    await e.collection('presences').doc('x').set({'classeId': 'p5A'});
    final repo = SchoolRepository(db, 'e');
    Eleve el(String id, String c) => Eleve(id: id, matricule: id, nom: id, prenom: '', classeId: c);
    final mouvements = <Mouvement>[Passe(el('a', 'p5A'), 'p6A'), Redouble(el('b', 'p5A')), Sort(el('c', 'p6A'), 'Fin de cycle 2026-2027')];
    final etapes = <String>[];
    await repo.cloturerAnnee(
        annee: '2026-2027', nouvelleAnnee: '2027-2028', mouvements: mouvements, arrieres: {'b': 50}, progression: etapes.add);

    final a = (await e.collection('eleves').doc('a').get()).data()!;
    expect([a['classeId'], a['anneePassage'], a['arriere'], a['redoublant']], ['p6A', '2026-2027', 0, false]);
    final b = (await e.collection('eleves').doc('b').get()).data()!;
    expect([b['classeId'], b['redoublant'], b['arriere']], ['p5A', true, 50]);
    final c = (await e.collection('eleves').doc('c').get()).data()!;
    expect([c['actif'], c['sortie']], [false, 'Fin de cycle 2026-2027']);
    for (final col in ['notes', 'paiements', 'deliberations', 'presences']) {
      expect((await e.collection(col).get()).docs, isEmpty, reason: col);
    }
    final archive = e.collection('annees').doc('2026-2027');
    expect((await archive.collection('notes').doc('a_fr_P1').get()).data()!['valeur'], 8);
    expect((await archive.collection('paiements').get()).docs.length, 1);
    expect((await e.get()).data()!['anneeScolaire'], '2027-2028');
    expect((await archive.get()).data()!['eleves'], 3);
    expect(etapes.first, 'Passage des élèves…');

    // Relancée (coupure) : les élèves déjà passés ne bougent pas une 2e fois.
    await repo.cloturerAnnee(
        annee: '2026-2027', nouvelleAnnee: '2027-2028', mouvements: [Passe(el('a', 'p6A'), 'h1')], arrieres: const {});
    expect((await e.collection('eleves').doc('a').get()).data()!['classeId'], 'p6A');
  });

  test('proclamation PDF', () async {
    const ecole = Ecole(id: 'e', nom: 'CS La Référence', anneeScolaire: '2026-2027');
    final bytes = await PdfService.proclamation(
      ecole: ecole,
      classe: classes[2],
      titre: 'Proclamation des résultats',
      lignes: [
        (eleve: const Eleve(id: 'a', matricule: 'EL-1', nom: 'MBUYI', prenom: 'Grâce', classeId: 'p5A'), pourcentage: 78.5, place: 1, decision: 'Admis(e)'),
        (eleve: const Eleve(id: 'b', matricule: 'EL-2', nom: 'KABEYA', prenom: 'Jean', classeId: 'p5A'), pourcentage: 41.0, place: 2, decision: 'Ajourné(e) — redouble'),
      ],
    );
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
