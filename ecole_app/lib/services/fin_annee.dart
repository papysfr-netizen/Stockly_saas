import '../core/evaluation.dart';
import '../models/classe.dart';
import '../models/deliberation.dart';
import '../models/eleve.dart';

/// Décision proposée au conseil de classe.
/// * maternelle : admis (évaluation en cotes) ;
/// * moins de 50 % : ajourné ;
/// * 50 % ou plus avec des branches sous 50 % : repêchage au secondaire
///   (calendrier officiel : examens de repêchage entre les deux délibérations),
///   admis au primaire, qui n'a pas de repêchage ;
/// * sinon admis.
DecisionEleve? proposerDecision(Cycle cycle, double? pourcentage, List<String> branchesEchouees) {
  if (cycle == Cycle.maternelle) return const DecisionEleve(Decision.admis);
  if (pourcentage == null) return null;
  if (pourcentage < 50) return const DecisionEleve(Decision.ajourne);
  if (branchesEchouees.isNotEmpty && cycle == Cycle.secondaire) {
    return DecisionEleve(Decision.repechage, branches: branchesEchouees);
  }
  return const DecisionEleve(Decision.admis);
}

/// Décision après le repêchage : admis si chaque branche repassée atteint
/// 50 % de [surParBranche] ; ajourné sinon ; nulle tant qu'une note manque.
Decision? decisionApresRepechage(DecisionEleve d, Map<String, double> surParBranche) {
  if (d.decision != Decision.repechage || d.branches.isEmpty) return null;
  var reussi = true;
  for (final b in d.branches) {
    final n = d.notesRepechage[b];
    final sur = surParBranche[b];
    if (n == null || sur == null || sur == 0) return null;
    if (n * 100 / sur < 50) reussi = false;
  }
  return reussi ? Decision.admis : Decision.ajourne;
}

/// Où en est la délibération d'une classe.
enum EtatDeliberation { aFaire, repechageEnCours, terminee }

EtatDeliberation etatDeliberation(Deliberation? d, Iterable<String> eleveIds) {
  if (d == null || eleveIds.isEmpty) return eleveIds.isEmpty ? EtatDeliberation.terminee : EtatDeliberation.aFaire;
  if (eleveIds.any((id) => d.decisions[id] == null)) return EtatDeliberation.aFaire;
  if (eleveIds.any((id) => d.decisions[id]!.effective == null)) return EtatDeliberation.repechageEnCours;
  return EtatDeliberation.terminee;
}

// ------------------------------------------------------------------
// Passage de classe
// ------------------------------------------------------------------

/// Tous les niveaux dans l'ordre du parcours : maternelle → humanités.
final List<(Cycle, String)> parcoursRdc = [
  for (final c in Cycle.values)
    for (final n in c.niveauxRdc) (c, n),
];

/// Classe d'accueil proposée pour les admis de [classe] :
/// la classe du niveau suivant, de même section, puis de même lettre
/// (« 5e année A » → « 6e année A ») ; chaîne vide = fin de cycle (sortants)
/// quand l'école n'a pas le niveau suivant ; nul si on ne peut pas deviner.
String? classeSuivante(Classe classe, List<Classe> classes) {
  final i = parcoursRdc.indexWhere((p) => p.$1 == classe.cycle && p.$2 == classe.niveau);
  if (i < 0) return null; // niveau libre : à choisir
  if (i == parcoursRdc.length - 1) return ''; // 4e humanité : sortants
  final (cycle, niveau) = parcoursRdc[i + 1];
  final candidates = classes.where((c) => c.cycle == cycle && c.niveau == niveau).toList();
  if (candidates.isEmpty) return '';
  if (candidates.length == 1) return candidates.single.id;
  final memeSection = candidates.where((c) => c.section.isNotEmpty && c.section == classe.section).toList();
  if (memeSection.length == 1) return memeSection.single.id;
  final lettre = classe.nom.trim().split(' ').last;
  final memeLettre = candidates.where((c) => c.nom.trim().split(' ').last == lettre).toList();
  if (memeLettre.length == 1) return memeLettre.single.id;
  return null;
}

/// Ce qui arrivera à un élève à la clôture.
sealed class Mouvement {
  const Mouvement(this.eleve);
  final Eleve eleve;
}

class Passe extends Mouvement {
  const Passe(super.eleve, this.vers);
  final String vers;
}

class Redouble extends Mouvement {
  const Redouble(super.eleve);
}

class Sort extends Mouvement {
  const Sort(super.eleve, this.motif);
  final String motif;
}

/// Mouvements de tous les élèves, à partir des décisions et des classes
/// d'accueil ([cibles] : classe → classe d'accueil, '' = sortants).
/// [problemes] : ce qui empêche de clôturer.
({List<Mouvement> mouvements, List<String> problemes}) planPassage({
  required List<Eleve> eleves,
  required List<Classe> classes,
  required Map<String, Deliberation> deliberations,
  required Map<String, String?> cibles,
  required String annee,
}) {
  final noms = {for (final c in classes) c.id: c.nom};
  final mouvements = <Mouvement>[];
  final problemes = <String>{};
  for (final e in eleves) {
    final d = deliberations[e.classeId]?.decisions[e.id]?.effective;
    final classe = noms[e.classeId] ?? 'classe inconnue';
    switch (d) {
      case null:
        problemes.add('$classe : décision manquante ou repêchage non tranché (${e.nomComplet}…)');
      case Decision.ajourne:
        mouvements.add(Redouble(e));
      case Decision.abandon:
        mouvements.add(Sort(e, 'Abandon $annee'));
      case Decision.admis:
        final cible = cibles[e.classeId];
        if (cible == null) {
          problemes.add('$classe : choisissez la classe d\'accueil des admis');
        } else if (cible.isEmpty) {
          mouvements.add(Sort(e, 'Fin de cycle $annee'));
        } else {
          mouvements.add(Passe(e, cible));
        }
      case Decision.repechage:
        problemes.add('$classe : repêchage non tranché');
    }
  }
  return (mouvements: mouvements, problemes: problemes.toList()..sort());
}

/// « 2026-2027 » → « 2027-2028 ».
String anneeSuivante(String annee) {
  final m = RegExp(r'^(\d{4})\s*[-/]\s*(\d{4})$').firstMatch(annee.trim());
  if (m == null) {
    final y = DateTime.now().year;
    return '$y-${y + 1}';
  }
  return '${int.parse(m[1]!) + 1}-${int.parse(m[2]!) + 1}';
}

/// « Repêchage en Mathématiques, Physique → admis(e) » pour les bulletins.
String libelleDecision(DecisionEleve d, List<Matiere> matieres) {
  final noms = {for (final m in matieres) m.id: m.nom};
  if (d.decision != Decision.repechage) return d.decision.label;
  final branches = d.branches.map((b) => noms[b] ?? b).join(', ');
  final apres = d.finale == null ? '' : ' → après repêchage : ${d.finale!.label}';
  return 'Repêchage en $branches$apres';
}
