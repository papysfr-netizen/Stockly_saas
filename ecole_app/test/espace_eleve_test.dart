import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/models/app_user.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("invitation de l'élève et refus si le numéro est déjà pris", () async {
    final db = FakeFirebaseFirestore();
    final repo = SchoolRepository(db, 'e');
    await repo.inviterEleve(identifiant: '+243990000222', nom: 'MBUYI Héritier', eleveId: 'h2S-2');
    final inv = (await db.collection('invitations').doc('+243990000222').get()).data()!;
    expect([inv['role'], inv['eleveIds'], inv['ecoleId']], ['eleve', ['h2S-2'], 'e']);

    await db.collection('users').doc('p').set({'ecoleId': 'e', 'telephone': '+243812345678', 'role': 'parent'});
    expect(() => repo.inviterEleve(identifiant: '+243812345678', nom: 'x', eleveId: 'a'), throwsStateError);
    await db.collection('invitations').doc('+243811111111').set({'role': 'parent', 'ecoleId': 'e'});
    expect(() => repo.inviterEleve(identifiant: '+243811111111', nom: 'x', eleveId: 'a'), throwsStateError);
  });

  test('rôle élève', () {
    expect(Role.eleve.label, 'Élève');
    expect(RoleX.parse('eleve'), Role.eleve);
    const u = AppUser(uid: 'u', nom: 'x', role: Role.eleve, ecoleId: 'e');
    expect([u.isStaff, u.canManageEleves, u.canSaisirNotes, u.canManagePaiements], [false, false, false, false]);
  });
}
