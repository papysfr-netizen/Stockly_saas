import 'evaluation.dart';

/// Branche proposée par le modèle « programme national ».
class BrancheModele {
  const BrancheModele(this.nom, this.maxima);
  final String nom;

  /// Maxima par période (l'examen vaut le double). Ignoré en maternelle.
  final double maxima;
}

/// Modèle INDICATIF des branches d'une classe en RD Congo, inspiré des
/// domaines du programme national (langues, mathématiques, sciences,
/// univers social, arts, développement personnel).
///
/// Les maxima ne viennent pas d'un texte officiel : ils varient d'une école
/// à l'autre. Chaque école les ajuste après chargement.
/// Le secondaire n'a pas de modèle, car les branches dépendent de l'option.
List<BrancheModele> modeleBranches(Cycle cycle, String niveau) {
  switch (cycle) {
    case Cycle.maternelle:
      return _maternelle;
    case Cycle.secondaire:
      return const [];
    case Cycle.primaire:
      final annee = int.tryParse(RegExp(r'^\d').stringMatch(niveau.trim()) ?? '');
      if (annee == null || annee < 1 || annee > 6) return const [];
      if (annee <= 2) return _elementaire;
      if (annee <= 4) return _moyen;
      return _terminal;
  }
}

/// Nom de degré affiché à l'utilisateur.
String? degrePrimaire(String niveau) {
  final annee = int.tryParse(RegExp(r'^\d').stringMatch(niveau.trim()) ?? '');
  if (annee == null || annee < 1 || annee > 6) return null;
  return annee <= 2 ? 'degré élémentaire' : annee <= 4 ? 'degré moyen' : 'degré terminal';
}

/// Compare deux noms de branches sans tenir compte de la casse, des accents
/// ni des espaces.
String cleBranche(String nom) {
  const accents = {
    'à': 'a', 'â': 'a', 'ä': 'a', 'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
    'î': 'i', 'ï': 'i', 'ô': 'o', 'ö': 'o', 'ù': 'u', 'û': 'u', 'ü': 'u', 'ç': 'c',
    '’': "'",
  };
  final b = StringBuffer();
  for (final ch in nom.toLowerCase().trim().split('')) {
    b.write(accents[ch] ?? ch);
  }
  return b.toString().replaceAll(RegExp(r'\s+'), ' ');
}

const _maternelle = [
  BrancheModele('Langage', 0),
  BrancheModele('Activités prémathématiques', 0),
  BrancheModele("Activités d'éveil", 0),
  BrancheModele('Graphisme', 0),
  BrancheModele('Dessin et arts plastiques', 0),
  BrancheModele('Chants et comptines', 0),
  BrancheModele('Éducation physique', 0),
  BrancheModele('Éducation religieuse et morale', 0),
  BrancheModele('Vie pratique', 0),
];

const _elementaire = [
  BrancheModele('Religion', 10),
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  BrancheModele('Langues congolaises', 40),
  BrancheModele('Français', 20),
  BrancheModele('Arithmétique', 20),
  BrancheModele('Mesures de grandeur', 10),
  BrancheModele('Formes géométriques', 10),
  BrancheModele('Problèmes', 10),
  BrancheModele("Sciences d'éveil", 10),
  BrancheModele('Écriture', 10),
  BrancheModele('Dessin', 10),
  BrancheModele('Chant et musique', 10),
  BrancheModele('Travaux manuels', 10),
  BrancheModele('Éducation physique et sportive', 10),
];

const _moyen = [
  BrancheModele('Religion', 10),
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  BrancheModele('Langues congolaises', 30),
  BrancheModele('Français', 40),
  BrancheModele('Arithmétique', 20),
  BrancheModele('Mesures de grandeur', 10),
  BrancheModele('Formes géométriques', 10),
  BrancheModele('Problèmes', 10),
  BrancheModele("Sciences d'éveil", 10),
  BrancheModele('Géographie', 10),
  BrancheModele('Histoire', 10),
  BrancheModele('Calligraphie', 10),
  BrancheModele('Dessin', 10),
  BrancheModele('Chant et musique', 10),
  BrancheModele('Travaux manuels', 10),
  BrancheModele('Éducation physique et sportive', 10),
];

const _terminal = [
  BrancheModele('Religion', 10),
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  BrancheModele('Langues congolaises', 20),
  BrancheModele('Français', 50),
  BrancheModele('Arithmétique', 30),
  BrancheModele('Mesures de grandeur', 10),
  BrancheModele('Formes géométriques', 10),
  BrancheModele('Problèmes', 20),
  BrancheModele('Sciences', 20),
  BrancheModele('Géographie', 20),
  BrancheModele('Histoire', 20),
  BrancheModele('Calligraphie', 10),
  BrancheModele('Dessin', 10),
  BrancheModele('Chant et musique', 10),
  BrancheModele('Travaux manuels', 10),
  BrancheModele('Éducation physique et sportive', 10),
];
