import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/ecole.dart';
import 'package:ecole_app/models/frais.dart';
import 'package:ecole_app/models/scolarite.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting('fr_FR'));
  Paiement p(double m, {String? rub}) =>
      Paiement(id: '', eleveId: 'a', classeId: 'c', montant: m, date: DateTime(2026, 10, 1), rubriqueId: rub);
  final rubriques = rubriquesModele(2026);
  const montants = {'inscription': 20.0, 'tranche1': 100.0, 'tranche2': 100.0, 'tranche3': 100.0, 'examen': 30.0};

  test('modèle RDC : échéances de l\'année scolaire', () {
    expect(rubriques.map((r) => r.id), ['inscription', 'tranche1', 'tranche2', 'tranche3', 'examen']);
    expect(rubriques[1].echeance, DateTime(2026, 10, 31));
    expect(rubriques[2].echeance, DateTime(2027, 1, 31));
    final r = Rubrique.fromMap(rubriques[1].toMap());
    expect([r.id, r.nom, r.echeance], ['tranche1', 'Minerval — 1re tranche', DateTime(2026, 10, 31)]);
  });

  test('répartition : arriéré puis rubriques par échéance', () {
    final s = situationFrais(rubriques: rubriques, montants: montants, paiements: [p(70), p(80)], arriere: 30);
    expect(s.map((l) => l.libelle).first, 'Arriéré des années précédentes');
    expect(s.map((l) => l.paye), [30, 20, 100, 0, 0, 0]);
    expect(s.map((l) => l.reste), [0, 0, 0, 100, 100, 30]);
  });

  test('paiement rattaché à une rubrique, excédent réparti', () {
    final s = situationFrais(
        rubriques: rubriques, montants: montants, paiements: [p(30, rub: 'examen'), p(50, rub: 'examen')]);
    final ex = s.firstWhere((l) => l.rubriqueId == 'examen');
    expect([ex.paye, ex.reste], [30, 0]);
    // les 50 restants couvrent d'abord l'inscription (20) puis la 1re tranche (30)
    expect(s.firstWhere((l) => l.rubriqueId == 'inscription').paye, 20);
    expect(s.firstWhere((l) => l.rubriqueId == 'tranche1').paye, 30);
  });

  test('retards : date limite dépassée et non soldé', () {
    final s = situationFrais(rubriques: rubriques, montants: montants, paiements: [p(5)], arriere: 10);
    final jour = DateTime(2026, 11, 30);
    final retards = s.where((l) => l.enRetard(jour)).map((l) => l.libelle).toList();
    expect(retards, ['Arriéré des années précédentes', "Frais d'inscription", 'Minerval — 1re tranche']);
    // la 2e tranche n'est pas encore due
    expect(s.firstWhere((l) => l.rubriqueId == 'tranche2').enRetard(jour), isFalse);
    // le jour de l'échéance n'est pas encore un retard
    expect(s.firstWhere((l) => l.rubriqueId == 'tranche1').enRetard(DateTime(2026, 10, 31, 15)), isFalse);
    // rubrique à 0 pour la classe : absente
    expect(situationFrais(rubriques: rubriques, montants: const {'tranche1': 10}, paiements: const []).length, 1);
  });

  test('conversion CDF ↔ USD au taux du jour', () {
    expect(convertir(28500, de: 'CDF', vers: 'USD', tauxCdf: 2850), 10);
    expect(convertir(10, de: 'USD', vers: 'CDF', tauxCdf: 2850), 28500);
    expect(convertir(10, de: 'USD', vers: 'USD', tauxCdf: 2850), 10);
    expect(convertir(10, de: 'USD', vers: 'CDF', tauxCdf: 0), 10);
    expect(arrondir(10.4567, 'USD'), 10.46);
    expect(arrondir(10.6, 'CDF'), 11);
    const e1 = Ecole(id: 'e', nom: 'x', devise: 'USD', tauxCdf: 2850);
    expect(e1.devisesAcceptees, ['USD', 'CDF']);
    const e2 = Ecole(id: 'e', nom: 'x', devise: 'USD');
    expect(e2.devisesAcceptees, ['USD']);
    const e3 = Ecole(id: 'e', nom: 'x', devise: 'XOF', tauxCdf: 2850);
    expect(e3.devisesAcceptees, ['XOF']);
    final verse = Paiement(
        id: '', eleveId: 'a', classeId: 'c', montant: 17.54, date: DateTime(2026), devise: 'CDF', montantVerse: 50000, taux: 2850);
    expect(detailVersement(verse, 'USD'), matches(RegExp(r'^50.000 CDF \(taux 2.850\)$')));
    expect(detailVersement(p(10), 'USD'), '');
  });

  test('enregistrement : rubriques, taux, paiement en CDF', () async {
    final db = FakeFirebaseFirestore();
    await db.collection('ecoles').doc('e').set({'nom': 'École', 'devise': 'USD'});
    final repo = SchoolRepository(db, 'e');
    await repo.majFrais(rubriques: rubriques, tauxCdf: 2850);
    final ecole = await repo.ecole().first;
    expect(ecole.rubriques.length, 5);
    expect(ecole.tauxCdf, 2850);
    final paye = await repo.encaisser(Paiement(
        id: '', eleveId: 'a', classeId: 'c', montant: 17.54, date: DateTime(2026, 11, 30),
        rubriqueId: 'tranche1', devise: 'CDF', montantVerse: 50000, taux: 2850));
    final lu = (await repo.paiements().first).single;
    expect([lu.rubriqueId, lu.devise, lu.montantVerse, lu.taux, lu.montant], ['tranche1', 'CDF', 50000, 2850, 17.54]);
    expect(lu.recuNumero, paye.recuNumero);
  });
}
