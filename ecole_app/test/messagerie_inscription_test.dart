import 'dart:math';

import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/demande_acces.dart';
import 'package:ecole_app/models/message.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('code école : format, saisie et matricules', () {
    final code = genererCodeInscription(Random(1));
    expect(code, matches(RegExp(r'^[A-HJ-KM-NP-Z2-9]{4}-[A-HJ-KM-NP-Z2-9]{4}$')));
    expect(normaliserCode(' abcd 2345 '), 'ABCD-2345');
    expect(normaliserCode('abcd-2345'), 'ABCD-2345');
    expect(memeMatricule('el2026-00012', 'EL2026 00012'), isTrue);
    expect(memeMatricule('EL2026-00012', 'EL2026-00013'), isFalse);
    expect(memeMatricule('', ''), isFalse);
  });

  test('aperçu du dernier message', () {
    expect(apercu('  Bonjour\n  madame  '), 'Bonjour madame');
    expect(apercu('x' * 200).length, 120);
  });

  test("code d'inscription : création, remplacement, désactivation", () async {
    final db = FakeFirebaseFirestore();
    await db.collection('ecoles').doc('e').set({'nom': 'École'});
    final repo = SchoolRepository(db, 'e');
    final c1 = await repo.activerCodeInscription(nomEcole: 'École');
    expect((await db.collection('codesInscription').doc(c1).get()).data()!['ecoleId'], 'e');
    expect((await db.collection('ecoles').doc('e').get()).data()!['codeInscription'], c1);
    final c2 = await repo.activerCodeInscription(nomEcole: 'École', ancien: c1);
    expect((await db.collection('codesInscription').doc(c1).get()).exists, isFalse);
    expect((await db.collection('codesInscription').doc(c2).get()).exists, isTrue);
    await repo.desactiverCodeInscription(c2);
    expect((await db.collection('codesInscription').get()).docs, isEmpty);
    expect((await db.collection('ecoles').doc('e').get()).data()!['codeInscription'], '');
  });

  test('demande acceptée : invitation du parent, demande supprimée ; refus', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await db.collection('demandesAcces').doc('u1').set({
      'ecoleId': 'e', 'nom': 'M. Mbuyi', 'identifiant': '+243812345678', 'matricule': 'EL-1', 'statut': 'attente',
    });
    await db.collection('demandesAcces').doc('u2').set({
      'ecoleId': 'e', 'nom': 'X', 'identifiant': '+243811111111', 'matricule': 'EL-9', 'statut': 'attente',
    });
    await db.collection('demandesAcces').doc('u3').set({'ecoleId': 'autre', 'nom': 'Y', 'statut': 'attente'});
    final demandes = await repo.demandesAcces().first;
    expect(demandes.map((d) => d.uid), unorderedEquals(['u1', 'u2']));

    await repo.accepterDemande(demandes.firstWhere((d) => d.uid == 'u1'), 'eleveA');
    final inv = (await db.collection('invitations').doc('+243812345678').get()).data()!;
    expect([inv['role'], inv['ecoleId'], inv['eleveIds'], inv['nom']], ['parent', 'e', ['eleveA'], 'M. Mbuyi']);
    expect((await db.collection('demandesAcces').doc('u1').get()).exists, isFalse);

    await repo.refuserDemande('u2', 'Matricule introuvable');
    final r = DemandeAcces.fromDoc(await db.collection('demandesAcces').doc('u2').get());
    expect([r.refusee, r.motif], [true, 'Matricule introuvable']);
  });

  test('messagerie : envoi, aperçu, non-lu, lecture', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await repo.envoyerMessage(
        eleveId: 'a', classeId: 'c1', eleveNom: 'MBUYI Grâce', texte: 'Bonjour, Grâce sera absente demain.',
        auteurUid: 'parent', auteurNom: 'M. Mbuyi', deParent: true);
    var conv = (await repo.conversations().first).single;
    expect([conv.eleveId, conv.classeId, conv.luParEcole, conv.luParParent], ['a', 'c1', false, true]);
    expect(conv.dernierAuteur, 'M. Mbuyi');
    expect(await repo.conversations(classeIds: ['c2']).first, isEmpty);
    expect((await repo.conversations(classeIds: ['c1']).first).length, 1);

    await repo.marquerLu('a', parent: false);
    await repo.envoyerMessage(
        eleveId: 'a', classeId: 'c1', eleveNom: 'MBUYI Grâce', texte: 'Bien noté, merci.',
        auteurUid: 'dir', auteurNom: 'La direction', deParent: false);
    conv = (await repo.conversation('a').first)!;
    expect([conv.luParEcole, conv.luParParent, conv.dernierMessage], [true, false, 'Bien noté, merci.']);
    final msgs = await repo.messages('a').first;
    expect(msgs.map((m) => m.deParent), [true, false]);
    expect(await repo.conversation('inconnu').first, isNull);
  });
}
