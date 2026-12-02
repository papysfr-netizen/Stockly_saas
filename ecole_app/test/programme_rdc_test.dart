import 'package:ecole_app/core/evaluation.dart';
import 'package:ecole_app/core/programme_rdc.dart';
import 'package:ecole_app/data/school_repository.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('modèle selon le degré', () {
    expect(degrePrimaire('1re année'), 'degré élémentaire');
    expect(degrePrimaire('4e année'), 'degré moyen');
    expect(degrePrimaire('6e année'), 'degré terminal');
    expect(modeleBranches(Cycle.primaire, '2e année').map((b) => b.nom), isNot(contains('Histoire')));
    expect(modeleBranches(Cycle.primaire, '5e année').map((b) => b.nom), contains('Géographie'));
    expect(modeleBranches(Cycle.primaire, '1re année'), hasLength(11));
    expect(modeleBranches(Cycle.primaire, '3e année'), hasLength(13));
    expect(modeleBranches(Cycle.maternelle, '1re maternelle'), hasLength(12));
    expect(modeleBranches(Cycle.primaire, ''), isEmpty);
    expect(modeleBranches(Cycle.secondaire, '1re humanité'), isEmpty);
    expect(modeleBranches(Cycle.maternelle, '2e maternelle'), isNotEmpty);
    for (final n in Cycle.primaire.niveauxRdc) {
      final noms = modeleBranches(Cycle.primaire, n).map((b) => cleBranche(b.nom)).toList();
      expect(noms.toSet().length, noms.length, reason: 'doublon en $n');
    }
  });

  test('cleBranche ignore casse, accents et espaces', () {
    expect(cleBranche('  Éducation   physique '), cleBranche('education physique'));
  });

  test('ajout sans doublon des branches existantes', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    final col = db.collection('ecoles').doc('e').collection('matieres');
    await col.add({'classeId': 'c1', 'nom': 'francais', 'maxima': 60});
    await col.add({'classeId': 'autre', 'nom': 'Religion', 'maxima': 10});
    final modele = modeleBranches(Cycle.primaire, '3e année');

    final nb = await repo.ajouterBranchesModele('c1', modele);
    expect(nb, modele.length - 1);
    final docs = (await col.where('classeId', isEqualTo: 'c1').get()).docs;
    expect(docs.length, modele.length);
    // La branche existante garde ses maxima.
    expect(docs.where((d) => d['nom'] == 'francais').single['maxima'], 60);
    expect(docs.where((d) => d['nom'] == 'Religion').single['maxima'], 10);

    expect(await repo.ajouterBranchesModele('c1', modele), 0);
  });
}
