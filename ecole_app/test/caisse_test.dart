import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/depense.dart';
import 'package:ecole_app/models/scolarite.dart';
import 'package:ecole_app/services/caisse.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Paiement p(double m, DateTime d, {String mode = 'Espèces', String devise = '', double? verse}) => Paiement(
      id: '', eleveId: 'a', classeId: 'c', montant: m, date: d, mode: mode, devise: devise, montantVerse: verse, taux: verse == null ? 0 : 2850, recuNumero: 'R1');
  Depense d(double m, DateTime j, {String devise = 'USD', String mode = 'Espèces'}) =>
      Depense(id: '', date: j, libelle: 'x', montant: m, devise: devise, mode: mode);

  final paiements = [
    p(100, DateTime(2026, 11, 28, 9)),
    p(50, DateTime(2026, 11, 29, 9)),
    p(20, DateTime(2026, 11, 29, 10), mode: 'M-Pesa'),
    p(17.54, DateTime(2026, 11, 29, 11), devise: 'CDF', verse: 50000),
    p(30, DateTime(2026, 11, 30, 8)),
  ];
  final depenses = [d(40, DateTime(2026, 11, 29, 12)), d(10000, DateTime(2026, 11, 29, 13), devise: 'CDF')];
  final tous = mouvements(paiements, depenses, 'USD');

  test('versement réel : devise et montant versés', () {
    expect(versement(paiements[3], 'USD'), (50000.0, 'CDF'));
    expect(versement(paiements[0], 'USD'), (100.0, 'USD'));
  });

  test('bilan du jour sans arrêté : ouverture = cumul des jours précédents', () {
    final usd = bilanCaisse(jour: DateTime(2026, 11, 29), devise: 'USD', tous: tous, arretes: const []);
    expect([usd.ouverture, usd.entrees, usd.sorties, usd.attendu], [100, 50, 40, 110]); // M-Pesa hors caisse
    final cdf = bilanCaisse(jour: DateTime(2026, 11, 29), devise: 'CDF', tous: tous, arretes: const []);
    expect([cdf.ouverture, cdf.entrees, cdf.sorties, cdf.attendu], [0, 50000, 10000, 40000]);
  });

  test("après un arrêté : on repart de l'argent compté", () {
    const a = ArreteCaisse(jour: '2026-11-29', attendu: {'USD': 110, 'CDF': 40000}, compte: {'USD': 105, 'CDF': 40000});
    expect(a.ecart('USD'), -5);
    final usd = bilanCaisse(jour: DateTime(2026, 11, 30), devise: 'USD', tous: tous, arretes: const [a]);
    expect([usd.ouverture, usd.entrees, usd.attendu], [105, 30, 135]);
    // le jour même de l'arrêté, le bilan ne dépend pas de l'arrêté
    final jourMeme = bilanCaisse(jour: DateTime(2026, 11, 29), devise: 'USD', tous: tous, arretes: const [a]);
    expect(jourMeme.attendu, 110);
  });

  test('enregistrement : dépenses et arrêtés', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await repo.enregistrerDepense(Depense(
        id: '', date: DateTime(2026, 11, 30, 10), libelle: 'Craies', montant: 12, devise: 'USD',
        categorie: 'Fournitures et matériel didactique', beneficiaire: 'Librairie', saisiPar: 'M. Kalala'));
    final lue = (await repo.depenses().first).single;
    expect([lue.libelle, lue.montant, lue.categorie, lue.beneficiaire], ['Craies', 12, 'Fournitures et matériel didactique', 'Librairie']);
    await repo.arreterCaisse(const ArreteCaisse(jour: '2026-11-30', attendu: {'USD': 88}, compte: {'USD': 88}, par: 'K'));
    final a = (await repo.arretes().first).single;
    expect([a.jour, a.ecart('USD'), a.par], ['2026-11-30', 0, 'K']);
    await repo.supprimerDepense(lue.id);
    expect(await repo.depenses().first, isEmpty);
  });
}
