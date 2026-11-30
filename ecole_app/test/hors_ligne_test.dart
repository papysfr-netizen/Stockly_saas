import 'dart:async';

import 'package:ecole_app/core/hors_ligne.dart';
import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/scolarite.dart';
import 'package:ecole_app/widgets/common.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => delaiReseau = const Duration(milliseconds: 50));

  test("une écriture sans réponse du serveur ne bloque pas l'appli", () async {
    final jamais = Completer<void>().future; // comme une écriture hors connexion
    final debut = DateTime.now();
    await ecrireOuMettreEnAttente(jamais);
    expect(DateTime.now().difference(debut), lessThan(const Duration(seconds: 2)));
  });

  testWidgets('run() prévient que la saisie est gardée sur l\'appareil', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }))));
    bool? ok;
    await tester.runAsync(() async {
      ok = await run(ctx, () => Completer<void>().future, succes: 'Enregistré');
    });
    await tester.pump();
    expect(ok, isTrue);
    expect(find.text(messageHorsLigne), findsOneWidget);
    expect(find.text('Enregistré'), findsNothing);
  });

  testWidgets('run() en ligne : message de succès', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }))));
    await tester.runAsync(() => run(ctx, () async {}, succes: 'Enregistré'));
    await tester.pump();
    expect(find.text('Enregistré'), findsOneWidget);
  });

  test('encaissement Mobile Money : référence et n° de reçu', () async {
    delaiReseau = const Duration(seconds: 5);
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    final p = await repo.encaisser(Paiement(
        id: '', eleveId: 'a', classeId: 'c', montant: 25, date: DateTime(2026, 11, 30),
        mode: 'Airtel Money', reference: 'CI261130.0915.B98765'));
    expect(p.recuNumero, matches(RegExp(r'^R\d{4}-00001$')));
    final lu = (await repo.paiements().first).single;
    expect(lu.mode, 'Airtel Money');
    expect(lu.reference, 'CI261130.0915.B98765');
    expect(await repo.enLigne().first, isTrue);
  });

  test('totaux par mode et modes avec référence', () {
    Paiement p(double m, String mode) => Paiement(id: '', eleveId: 'a', classeId: 'c', montant: m, date: DateTime(2026), mode: mode);
    expect(totauxParMode([p(10, 'Orange Money'), p(5, 'Espèces'), p(20, 'M-Pesa'), p(1, 'Espèces')]),
        {'Espèces': 6, 'M-Pesa': 20, 'Orange Money': 10});
    expect(modesAvecReference.contains('Espèces'), isFalse);
    expect(estMobileMoney('Afrimoney'), isTrue);
    expect(estMobileMoney('Virement bancaire'), isFalse);
    expect(modesAvecReference.contains('Virement bancaire'), isTrue);
  });
}
