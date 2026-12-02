import 'package:ecole_app/data/school_repository.dart';
import 'package:ecole_app/demo/donnees_demo.dart';
import 'package:ecole_app/models/remplacement.dart';
import 'package:ecole_app/services/suivi_absences.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting('fr_FR'));

  test("l'école de démonstration se remplit sans erreur", () async {
    final db = FakeFirebaseFirestore();
    await remplirEcoleDemo(db, maintenant: DateTime(2026, 11, 30)); // un lundi
    final repo = SchoolRepository(db, ecoleDemo);
    expect(await repo.classes().first, hasLength(4));
    expect(await repo.eleves().first, hasLength(24));
    expect((await repo.notesClasse('p5A').first).length, 7 * 7 * 3);
    expect(await repo.creneaux().first, isNotEmpty);
    final remp = await repo.remplacementsDuJour('2026-11-30').first;
    expect(remp, isNotEmpty);
    expect(remp.where((r) => r.statut == StatutRemplacement.remplace), hasLength(1));
    expect(remp.where((r) => r.statut == StatutRemplacement.aPourvoir), isNotEmpty);
    final absences = await repo.absencesDepuis(DateTime(2026, 9, 1)).first;
    final suivre = elevesASuivre(absences, seuil: 3, maintenant: DateTime(2026, 11, 30));
    expect(suivre.map((x) => x.eleveId), ['p6A-3', 'h2S-4']);
    expect(absences.where((a) => a.enAttente), hasLength(1));
    // Délibération d'exemple cohérente avec les notes : 6 élèves décidés.
    final delib = (await repo.deliberations().first)['h2S']!;
    expect(delib.decisions, hasLength(6));
    expect((await repo.conversations().first).where((c) => !c.luParEcole), hasLength(1));
    final demandes = await repo.demandesAcces().first;
    final eleves = await repo.eleves().first;
    expect(demandes.single.matricule, eleves.firstWhere((x) => x.id == 'p6A-2').matricule);
  });
}
