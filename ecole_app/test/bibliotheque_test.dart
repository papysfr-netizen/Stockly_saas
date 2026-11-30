import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/app_user.dart';
import 'package:ecole_app/models/document_ecole.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DocumentEcole d(String id, String? classe, {String auteur = 'u1'}) =>
      DocumentEcole(id: id, titre: id, url: 'https://x.cd/$id', classeId: classe, auteurUid: auteur);

  test('liens acceptés', () {
    expect(lienValide('https://drive.google.com/file/d/abc/view'), isTrue);
    expect(lienValide(' http://site.cd/doc.pdf '), isTrue);
    expect(lienValide('drive.google.com/abc'), isFalse);
    expect(lienValide('javascript:alert(1)'), isFalse);
    expect(lienValide('https://localhost'), isFalse);
  });

  test("visibilité : toute l'école + classes de l'utilisateur", () {
    final tous = [d('ecole', null), d('c1', 'c1'), d('c2', 'c2')];
    expect(documentsVisibles(tous, null).map((e) => e.id), ['ecole', 'c1', 'c2']);
    expect(documentsVisibles(tous, {'c1'}).map((e) => e.id), ['ecole', 'c1']);
    expect(documentsVisibles(tous, {}).map((e) => e.id), ['ecole']);
  });

  test('qui peut modifier', () {
    const prof = AppUser(uid: 'u1', nom: 'P', role: Role.enseignant, ecoleId: 'e', email: 'p@x');
    const autre = AppUser(uid: 'u2', nom: 'Q', role: Role.enseignant, ecoleId: 'e', email: 'q@x');
    const secr = AppUser(uid: 'u3', nom: 'S', role: Role.secretariat, ecoleId: 'e', email: 's@x');
    const parent = AppUser(uid: 'u1x', nom: 'R', role: Role.parent, ecoleId: 'e', email: 'r@x');
    final doc = d('a', 'c1');
    expect(doc.modifiablePar(prof), isTrue);
    expect(doc.modifiablePar(autre), isFalse);
    expect(doc.modifiablePar(secr), isTrue);
    expect(doc.modifiablePar(parent), isFalse);
    expect(libelleCategorie('epreuves'), 'Épreuves et corrigés');
    expect(libelleCategorie('inconnu'), 'Autre');
  });

  test('ajout, modification et retrait', () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await repo.enregistrerDocument(const DocumentEcole(
        id: '', titre: 'Épreuve P1', url: 'https://drive.google.com/x', categorie: 'epreuves',
        classeId: 'c1', matiere: 'Calcul', auteurUid: 'u1', auteurNom: 'Marie'));
    var docs = await repo.documents().first;
    expect(docs.single.titre, 'Épreuve P1');
    expect(docs.single.date, isNotNull);
    expect(docs.single.classeId, 'c1');

    final date = docs.single.date;
    await repo.enregistrerDocument(DocumentEcole(
        id: docs.single.id, titre: 'Épreuve P1 + corrigé', url: docs.single.url, categorie: 'epreuves',
        classeId: 'c1', auteurUid: 'u1', auteurNom: 'Marie'));
    docs = await repo.documents().first;
    expect(docs.single.titre, 'Épreuve P1 + corrigé');
    expect(docs.single.date, date); // la date d'ajout est conservée

    await repo.supprimerDocument(docs.single.id);
    expect(await repo.documents().first, isEmpty);
  });
}
