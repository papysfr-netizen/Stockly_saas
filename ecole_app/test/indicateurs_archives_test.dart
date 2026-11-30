import 'package:ecole_app/core/evaluation.dart';
import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/absence_eleve.dart';
import 'package:ecole_app/models/classe.dart';
import 'package:ecole_app/models/eleve.dart';
import 'package:ecole_app/models/scolarite.dart';
import 'package:ecole_app/services/indicateurs.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('indicateurs d\'une classe', () {
    const c = Classe(id: 'c', nom: '5e A', fraisScolarite: 100);
    const eleves = [
      Eleve(id: 'a', matricule: '1', nom: 'A', prenom: '', classeId: 'c'),
      Eleve(id: 'b', matricule: '2', nom: 'B', prenom: '', classeId: 'c', arriere: 20),
      Eleve(id: 'x', matricule: '3', nom: 'X', prenom: '', classeId: 'autre'),
    ];
    const m = [Matiere(id: 'fr', classeId: 'c', nom: 'Français', maxima: 10)];
    Note n(String e, double v) => Note(id: '', eleveId: e, classeId: 'c', matiereId: 'fr', periode: 'P1', valeur: v, sur: 10);
    final i = indicateursClasse(
      systeme: SystemeEvaluation.rdc,
      classe: c,
      eleves: eleves,
      matieres: m,
      notes: [n('a', 8), n('b', 4)],
      paiements: [
        Paiement(id: '', eleveId: 'a', classeId: 'c', montant: 100, date: DateTime(2026)),
        Paiement(id: '', eleveId: 'x', classeId: 'autre', montant: 999, date: DateTime(2026)),
      ],
      absences: [
        AbsenceEleve(id: '1', eleveId: 'a', classeId: 'c', date: DateTime(2026, 10), statut: StatutPresence.absent),
        AbsenceEleve(id: '2', eleveId: 'b', classeId: 'c', date: DateTime(2026, 10), statut: StatutPresence.absent, justifiee: true),
        AbsenceEleve(id: '3', eleveId: 'b', classeId: 'c', date: DateTime(2026, 10), statut: StatutPresence.retard),
      ],
    );
    expect([i.effectif, i.moyenne, i.tauxReussite, i.evalues], [2, 60, 50, 2]);
    expect([i.attendu, i.encaisse, i.recouvrement!.toStringAsFixed(2)], [220, 100, '45.45']);
    expect([i.absences, i.absencesNonJustifiees, i.absencesParEleve], [2, 1, 1]);
  });

  test('archives : années, classe, paiements, élèves partis', () async {
    final db = FakeFirebaseFirestore();
    final e = db.collection('ecoles').doc('e');
    final a = e.collection('annees').doc('2026-2027');
    await a.set({'annee': '2026-2027'});
    await e.collection('annees').doc('2025-2026').set({'annee': '2025-2026'});
    await a.collection('notes').doc('n1').set({'eleveId': 'a', 'classeId': 'p5A', 'matiereId': 'fr', 'periode': 'P1', 'valeur': 8, 'sur': 10});
    await a.collection('notes').doc('n2').set({'eleveId': 'z', 'classeId': 'p6A', 'matiereId': 'fr', 'periode': 'P1', 'valeur': 5, 'sur': 10});
    await a.collection('deliberations').doc('p5A').set({'annee': '2026-2027', 'decisions': {'a': {'decision': 'admis'}}});
    await a.collection('paiements').doc('p').set({'eleveId': 'a', 'classeId': 'p5A', 'montant': 50, 'date': DateTime(2026, 10)});
    await e.collection('eleves').doc('a').set({'nom': 'MBUYI', 'prenom': 'Grâce', 'classeId': 'p6A', 'actif': false});
    final repo = SchoolRepository(db, 'e');
    expect(await repo.anneesArchivees(), ['2026-2027', '2025-2026']);
    final c = await repo.archiveClasse('2026-2027', 'p5A');
    expect(c.notes.map((n) => n.eleveId), ['a']);
    expect(c.deliberation!.decisions['a']!.decision.name, 'admis');
    expect((await repo.archivePaiements('2026-2027', eleveId: 'a')).single.montant, 50);
    final el = await repo.elevesParIds(['a', 'a', 'inconnu']);
    expect([el.single.nom, el.single.actif], ['MBUYI', false]);
  });
}
