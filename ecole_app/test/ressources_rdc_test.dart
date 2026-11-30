import 'dart:io';

import 'package:ecole_app/core/evaluation.dart';
import 'package:ecole_app/core/ressources_rdc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Liens relevés sur edu-nc.gouv.cd (programmes nationaux, documentation) et vérifiés
  // (réponse PDF) le 30/11/2026.
  final verifies = File('test/fixtures/liens_ministere_verifies.txt')
      .readAsLinesSync()
      .where((l) => l.trim().isNotEmpty)
      .toSet();

  test('chaque lien de chaque niveau est un lien vérifié du ministère', () {
    for (final c in Cycle.values) {
      for (final n in c.niveauxRdc) {
        final docs = ressourcesPour(c, n);
        expect(docs, isNotEmpty, reason: n);
        for (final d in docs) {
          expect(verifies, contains(d.url), reason: '$n : ${d.titre}');
        }
        expect(docs.map((d) => d.url).toSet().length, docs.length, reason: 'doublon en $n');
      }
    }
  });

  test('documents attendus par niveau', () {
    List<String> titres(Cycle c, String n) => ressourcesPour(c, n).map((d) => d.titre).toList();
    expect(titres(Cycle.primaire, '1re année'), contains("Manuel de l'élève – Lingala, 1re année"));
    expect(titres(Cycle.primaire, '1re année').where((t) => t.contains('Manuel') && t.contains('Kiswahili')),
        isEmpty);
    expect(titres(Cycle.primaire, '5e année').where((t) => t.contains('Manuel')), isEmpty);
    expect(titres(Cycle.primaire, '5e année'), contains("Cahier d'exercices – degré terminal (5e et 6e années)"));
    expect(titres(Cycle.secondaire, '8e année (EB)'), contains('Mathématiques – 8e année EB'));
    expect(titres(Cycle.secondaire, '3e humanité'), contains('Mathématiques – 3e humanité scientifique'));
    expect(ressourcesPour(Cycle.secondaire, '1re humanité').any((d) => d.url.contains('_-PE3_MATH')), isTrue);
  });
}
