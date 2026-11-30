import 'package:ecole_app/core/calendrier_rdc.dart';
import 'package:ecole_app/core/evaluation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calendrier officiel : dates clés', () {
    Evenement trouve(String titre, Cycle c) => calendrierPour({c}).firstWhere((e) => e.titre == titre);
    final ex = trouve('Examens du 1er trimestre', Cycle.primaire);
    expect([ex.debut, ex.fin], [DateTime(2026, 12, 10), DateTime(2026, 12, 17)]);
    expect(trouve('Examens de repêchage', Cycle.secondaire).debut, DateTime(2027, 6, 15));
    expect(calendrierPour({Cycle.primaire}).any((e) => e.titre == 'Examens de repêchage'), isFalse);
    expect(calendrierPour({Cycle.secondaire}).any((e) => e.titre.startsWith('ENAFEP')), isFalse);
    // trié par date de début
    final d = calendrierOfficiel.map((e) => e.debut).toList();
    expect([...d]..sort(), d);
    for (final e in calendrierOfficiel) {
      expect(e.fin.isBefore(e.debut), isFalse, reason: e.titre);
    }
  });

  test('prochaines étapes au 30 novembre 2026 (primaire)', () {
    final r = prochainesEtapes({Cycle.primaire}, DateTime(2026, 11, 30, 10));
    expect(r.periodes.map((e) => e.titre), ['2e période']);
    expect(r.aujourdhui, isEmpty);
    expect(r.prochains.first.titre, 'Examens du 1er trimestre');
    expect(r.prochains.first.joursAvant(DateTime(2026, 11, 30, 10)), 10);
    expect(r.prochains.map((e) => e.titre), contains('Vacances de Noël'));
  });

  test('pendant les examens et après la fin de l\'année', () {
    final r = prochainesEtapes({Cycle.secondaire}, DateTime(2027, 6, 15));
    expect(r.aujourdhui.map((e) => e.titre), contains('Examens de repêchage'));
    expect(calendrierAJour(DateTime(2027, 8, 31)), isTrue);
    expect(calendrierAJour(DateTime(2027, 9, 1)), isFalse);
  });
}
