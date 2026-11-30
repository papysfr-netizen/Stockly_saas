import '../core/evaluation.dart';
import '../models/absence_eleve.dart';
import '../models/classe.dart';
import '../models/eleve.dart';
import '../models/scolarite.dart';
import 'calculs.dart';

/// Indicateurs d'une classe pour la direction.
class IndicateursClasse {
  IndicateursClasse({
    required this.classe,
    required this.effectif,
    required this.moyenne,
    required this.tauxReussite,
    required this.evalues,
    required this.attendu,
    required this.encaisse,
    required this.absences,
    required this.absencesNonJustifiees,
  });
  final Classe classe;
  final int effectif;

  /// Pourcentage (RDC) ou moyenne sur 20 de la classe, toutes périodes saisies.
  final double? moyenne;

  /// Part des élèves notés qui atteignent le seuil (50 % ou 10/20).
  final double? tauxReussite;
  final int evalues;
  final double attendu;
  final double encaisse;
  final int absences;
  final int absencesNonJustifiees;

  double? get recouvrement => attendu <= 0 ? null : (encaisse > attendu ? attendu : encaisse) * 100 / attendu;
  double? get absencesParEleve => effectif == 0 ? null : absences / effectif;
}

IndicateursClasse indicateursClasse({
  required SystemeEvaluation systeme,
  required Classe classe,
  required List<Eleve> eleves,
  required List<Matiere> matieres,
  required List<Note> notes,
  required List<Paiement> paiements,
  required List<AbsenceEleve> absences,
}) {
  final dans = eleves.where((e) => e.classeId == classe.id).toList();
  final ids = {for (final e in dans) e.id};
  final maternelle = classe.cycle == Cycle.maternelle;
  final codes = [for (final p in periodesPour(systeme, classe.cycle)) p.code];
  final res = maternelle
      ? null
      : resultatsClasse(systeme: systeme, eleveIds: ids.toList(), matieres: matieres, codes: codes, ev: Evaluations(notes));
  final scores = res?.scores.values.whereType<double>().toList() ?? const <double>[];
  final seuil = seuilReussite(systeme);
  final abs = absences.where((a) => ids.contains(a.eleveId) && a.estAbsence).toList();
  double paye = 0;
  for (final p in paiements) {
    if (ids.contains(p.eleveId)) paye += p.montant;
  }
  return IndicateursClasse(
    classe: classe,
    effectif: dans.length,
    moyenne: res?.moyenne,
    tauxReussite: scores.isEmpty ? null : scores.where((s) => s >= seuil).length * 100 / scores.length,
    evalues: scores.length,
    attendu: dans.fold<double>(0, (s, e) => s + classe.fraisScolarite + e.arriere),
    encaisse: paye,
    absences: abs.length,
    absencesNonJustifiees: abs.where((a) => !a.justifiee).length,
  );
}
