import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stockly_saas/core/models/produit.dart';
import 'package:stockly_saas/features/assistant/assistant_service.dart';
import 'package:stockly_saas/views/financial_analysis/services/financial_calculation_service.dart';

void main() {
  test('Rapport : une ligne par ARTICLE (quantités, ventes, achats, marge additionnés)', () {
    final lignes = <Map<String, dynamic>>[
      {'cle': 'm', 'nom': 'MEDIUM', 'qte': 1, 'totalVente': 90.0, 'totalAchat': 78.0, 'marge': 12.0, 'date': DateTime(2026, 11, 2)},
      {'cle': 'm', 'nom': 'MEDIUM', 'qte': 1, 'totalVente': 90.0, 'totalAchat': 78.0, 'marge': 12.0, 'date': DateTime(2026, 11, 5)},
      {'cle': 'p', 'nom': 'MOUTAIN PANTS', 'qte': 1, 'totalVente': 350.0, 'totalAchat': 130.0, 'marge': 220.0, 'date': DateTime(2026, 11, 3)},
      {'cle': 'z', 'nom': 'ZIPPER', 'qte': 2, 'totalVente': 100.0, 'totalAchat': 120.0, 'marge': -20.0, 'date': DateTime(2026, 11, 4)},
    ];
    final r = FinancialCalculationService.margesParArticle(lignes);
    expect(r.map((a) => a['nom']), ['MOUTAIN PANTS', 'MEDIUM', 'ZIPPER']); // plus gros bénéfice d'abord
    final medium = r[1];
    expect(medium['qte'], 2.0);
    expect(medium['totalVente'], 180.0);
    expect(medium['marge'], 24.0);
    expect((medium['lignes'] as List).length, 2);
    expect(((medium['lignes'] as List).first as Map)['date'], DateTime(2026, 11, 5)); // la plus récente d'abord
  });

  test('Assistant : articles vendus et bénéfice par période, retours déduits', () {
    final maintenant = DateTime(2026, 12, 1, 15); // mardi
    Map<String, dynamic> vente(DateTime d, int q, {int retour = 0}) => {
          'date': Timestamp.fromDate(d),
          'montantTotal': 90.0 * q,
          'montantRetourne': 90.0 * retour,
          'coutMarchandises': 78.0 * q,
          'quantitesRetournees': [retour],
          'articles': [
            {'produitId': 'm', 'nom': 'MEDIUM', 'quantite': q, 'prixUnitaire': 90.0, 'prixAchat': 78.0},
          ],
        };
    final r = AssistantService.resumer(
      maintenant: maintenant,
      ventes: [
        vente(DateTime(2026, 11, 30, 10), 5), // lundi
        vente(DateTime(2026, 12, 1, 9), 8, retour: 1), // aujourd'hui
        vente(DateTime(2026, 11, 20, 9), 3), // semaine précédente
      ],
      creances: const [],
      dettesFournisseurs: const [],
      depenses: const [],
      produits: const <Produit>[],
    );
    final periodes = r['parPeriode'] as Map;
    final semaine = (periodes['cetteSemaine (depuis lundi)'] as Map)['articles'] as List;
    expect(semaine.single['nom'], 'MEDIUM');
    expect(semaine.single['quantite'], 12); // 5 + 8 − 1 retour
    expect(semaine.single['benefice'], 144); // 12 × 12 $
    final mois = (periodes['30derniersJours'] as Map)['articles'] as List;
    expect(mois.single['quantite'], 15);
  });
}
