import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/communique.dart';
import 'package:ecole_app/models/eleve.dart';
import 'package:ecole_app/services/communiques.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Eleve e(String id, String classe, String tel, {String parent = ''}) => Eleve(
      id: id, matricule: id, nom: id.toUpperCase(), prenom: 'X', classeId: classe, parentTelephone: tel, parentNom: parent);

  test('destinataires : un par numéro, frères et sœurs regroupés', () {
    final eleves = [
      e('b', 'c1', '0812345678', parent: 'M. Mbuyi'),
      e('a', 'c2', '+243 81 234 5678', parent: 'M. Mbuyi'), // même parent, autre classe
      e('c', 'c1', '0991112233', parent: 'Mme Kabeya'),
      e('d', 'c1', ''),
      e('f', 'c1', '123'),
    ];
    final tous = destinatairesCommunique(eleves, null, indicatif: '+243');
    expect(tous.destinataires.length, 2);
    final mbuyi = tous.destinataires.firstWhere((d) => d.parentNom == 'M. Mbuyi');
    expect(mbuyi.telephone, '+243812345678');
    expect(mbuyi.eleves.map((x) => x.id), unorderedEquals(['a', 'b']));
    expect(tous.sansNumero.map((x) => x.id), ['d', 'f']);

    final classe2 = destinatairesCommunique(eleves, 'c2', indicatif: '+243');
    expect(classe2.destinataires.single.eleves.map((x) => x.id), ['a']);

    const c = Communique(id: '1', titre: 'Congé', message: 'm', auteurUid: 'u', envoyes: ['a']);
    expect(classe2.destinataires.single.dejaEnvoye(c), isTrue);
    expect(mbuyi.dejaEnvoye(c), isFalse); // b n'a pas encore été prévenu
  });

  test('texte envoyé et visibilité', () {
    const c = Communique(id: '1', titre: 'Réunion de classe', message: ' Le 5 à 10 h. ', auteurUid: 'u', auteurNom: 'Mme Nsimba', classeId: 'c1');
    expect(texteCommunique(c, ecole: 'CS La Référence', classe: '5e A'),
        'CS La Référence — 5e A\nRÉUNION DE CLASSE\n\nLe 5 à 10 h.\n\nMme Nsimba');
    const ecole = Communique(id: '2', titre: 't', message: 'm', auteurUid: 'u');
    expect(communiquesVisibles([c, ecole], {'c2'}).map((x) => x.id), ['2']);
    expect(communiquesVisibles([c, ecole], null).length, 2);
    expect(modelesCommuniques, isNotEmpty);
  });

  test('publication et suivi des envois', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await repo.enregistrerCommunique(const Communique(id: '', titre: 'Congé', message: 'Pas cours lundi', auteurUid: 'u'));
    var c = (await repo.communiques().first).single;
    expect(c.envoyes, isEmpty);
    expect(c.date, isNotNull);
    await repo.noterCommuniqueEnvoye(c.id, ['a', 'b']);
    await repo.noterCommuniqueEnvoye(c.id, ['b', 'c']);
    c = (await repo.communiques().first).single;
    expect(c.envoyes, ['a', 'b', 'c']);
    await repo.supprimerCommunique(c.id);
    expect(await repo.communiques().first, isEmpty);
  });
}
