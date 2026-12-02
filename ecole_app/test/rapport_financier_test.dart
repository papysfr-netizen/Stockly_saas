import 'dart:io';

import 'package:ecole_app/models/classe.dart';
import 'package:ecole_app/models/depense.dart';
import 'package:ecole_app/models/ecole.dart';
import 'package:ecole_app/models/eleve.dart';
import 'package:ecole_app/models/frais.dart';
import 'package:ecole_app/models/scolarite.dart';
import 'package:ecole_app/services/excel_export.dart';
import 'package:ecole_app/services/pdf_service.dart';
import 'package:ecole_app/services/rapport_financier.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => initializeDateFormatting('fr_FR'));

  final ecole = Ecole(id: 'e', nom: 'CS La Référence', devise: 'USD', tauxCdf: 2500, anneeScolaire: '2026-2027',
      rubriques: rubriquesModele(2026));
  const classes = [
    Classe(id: 'c', nom: '5e A', fraisScolarite: 300, montants: {'inscription': 30, 'tranche1': 90, 'tranche2': 90, 'tranche3': 90}),
  ];
  const eleves = [
    Eleve(id: 'a', matricule: 'EL-1', nom: 'MBUYI', prenom: 'Grâce', classeId: 'c'),
    Eleve(id: 'b', matricule: 'EL-2', nom: 'KABEYA', prenom: 'Jean', classeId: 'c', arriere: 50),
  ];
  final paiements = [
    Paiement(id: '1', eleveId: 'a', classeId: 'c', montant: 120, date: DateTime(2026, 9, 20), mode: 'Espèces', motif: 'Frais scolaires'),
    Paiement(id: '2', eleveId: 'a', classeId: 'c', montant: 90, date: DateTime(2026, 11, 5), mode: 'M-Pesa', rubriqueId: 'tranche2'),
    Paiement(id: '3', eleveId: 'b', classeId: 'c', montant: 20, date: DateTime(2026, 11, 20), mode: 'Espèces',
        devise: 'CDF', montantVerse: 50000, taux: 2500, rubriqueId: 'inscription'),
  ];
  final depenses = [
    Depense(id: 'd1', date: DateTime(2026, 11, 10), libelle: 'Craies', montant: 15, devise: 'USD', categorie: 'Fournitures et matériel didactique'),
    Depense(id: 'd2', date: DateTime(2026, 11, 12), libelle: 'SNEL', montant: 25000, devise: 'CDF', categorie: 'Loyer, eau et électricité'),
    Depense(id: 'd3', date: DateTime(2026, 10, 1), libelle: 'Hors période', montant: 999, devise: 'USD'),
  ];

  List<SectionRapport> novembre() => rapportFinancier(
      ecole: ecole, classes: classes, eleves: eleves, paiements: paiements, depenses: depenses,
      debut: DateTime(2026, 11, 1), fin: DateTime(2026, 11, 30));

  Object cellule(SectionRapport s, String cle, [int col = 1]) => s.lignes.firstWhere((l) => l[0] == cle)[col];
  double v(Object o) => (o as Montant).v;

  test('résumé de novembre : encaissements, dépenses converties, résultat', () {
    final s = novembre();
    final resume = s.first;
    expect(v(cellule(resume, 'Encaissements')), 110);
    expect(v(cellule(resume, 'Dépenses')), 25); // 15 USD + 25 000 CDF à 2 500
    expect(v(resume.total![1]), 85);
    expect(resume.note, matches(RegExp(r'2.500 CDF')));
  });

  test('détails : catégories, modes, devises versées, situation', () {
    final s = novembre();
    SectionRapport sec(String debut) => s.firstWhere((x) => x.titre.startsWith(debut));
    expect(v(cellule(sec('Encaissements par catégorie'), 'Minerval — 2e tranche')), 90);
    expect(v(cellule(sec('Encaissements par catégorie'), "Frais d'inscription")), 20);
    expect(v(cellule(sec('Encaissements par mode'), 'M-Pesa')), 90);
    final devises = sec('Argent reçu par devise');
    expect(cellule(devises, 'CDF'), (v: 50000.0, devise: 'CDF'));
    expect(v(cellule(sec('Dépenses par catégorie'), 'Loyer, eau et électricité')), 10);
    final situ = sec('Situation des frais');
    // attendu : 300 + 300 + 50 d'arriéré ; payé jusqu'au 30/11 : 230
    expect([v(situ.total![2]), v(situ.total![3]), v(situ.total![4])], [650, 230, 420]);
    expect(situ.total![6], '35.4 %');
    // en retard au 30/11 : l'arriéré de b, son inscription et la 1re tranche de chacun
    expect(v(situ.total![5]), greaterThan(0));
  });

  test('PDF et Excel', () async {
    final sections = novembre();
    final pdf = await PdfService.rapportFinancier(ecole: ecole, periode: 'Novembre 2026', sections: sections);
    expect(String.fromCharCodes(pdf.take(4)), '%PDF');
    final dir = Platform.environment['BULLETIN_DIR'];
    if (dir != null) File('$dir/rapport_financier.pdf').writeAsBytesSync(pdf);
    final x = Excel.decodeBytes(exporterRapportFinancier(ecole: ecole, periode: 'Novembre 2026', sections: sections));
    final rows = x.tables['Rapport']!.rows;
    expect(rows.first.first?.value.toString(), contains('Rapport financier'));
    expect(rows.any((r) => r.isNotEmpty && r.first?.value.toString() == 'Résultat de la période'), isTrue);
  });

  test('périodes proposées', () {
    final p = periodesRapport('2026-2027', DateTime(2026, 11, 30));
    expect(p.first.debut, DateTime(2026, 11));
    expect(p.first.fin, DateTime(2026, 11, 30));
    expect(p[1].debut, DateTime(2026, 10));
    expect(p.last.debut, DateTime(2026, 8));
  });
}
