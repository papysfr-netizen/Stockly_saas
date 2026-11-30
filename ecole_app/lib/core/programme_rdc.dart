import 'evaluation.dart';

/// Branche proposée par le modèle « programme national ».
class BrancheModele {
  const BrancheModele(this.nom, this.maxima);
  final String nom;

  /// Maxima par période (l'examen vaut le double). Ignoré en maternelle.
  final double maxima;
}

/// Branches d'une classe en RD Congo.
///
/// Sources officielles (site du ministère, edu-nc.gouv.cd) :
/// * primaire : programme national de 2010, présenté dans le livret IFADEM
///   n° 4 « Nouveau programme de l'enseignement primaire » : 5 domaines,
///   13 branches (11 au degré élémentaire, sans histoire ni géographie),
///   et la part de chaque domaine dans l'horaire de chaque année (p. 63) ;
/// * maternelle : les 12 activités du Recueil de normes de l'enseignement
///   préscolaire (2022).
///
/// Les maxima sont PROPOSÉS : ils respectent à peu près la part officielle
/// de chaque domaine, mais leur répartition entre les branches d'un même
/// domaine n'est pas fixée par ces documents. Chaque école les ajuste.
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
  BrancheModele('Activités de langage', 0),
  BrancheModele('Activités sensorielles', 0),
  BrancheModele('Activités mathématiques', 0),
  BrancheModele("Activités d'arts plastiques", 0),
  BrancheModele('Activités musicales', 0),
  BrancheModele('Activités libres', 0),
  BrancheModele('Activités psychomotrices', 0),
  BrancheModele('Activités physiques', 0),
  BrancheModele('Activités de comportement', 0),
  BrancheModele('Activités de vie pratique', 0),
  BrancheModele('Activités exploratoires', 0),
  BrancheModele('Activités de promotion de la santé', 0),
];

// Part officielle des domaines (programme 2010) :
//             langues  math-sc-techno  univers social  arts  dév. personnel
// 1re-2e      44,4 %   36 %            8,3 %           3 %   8,3 %
// 3e-4e       36 %     39 %            14 %            3 %   8 %
// 5e-6e       34 %     42 %            13 %            3 %   8 %

const _elementaire = [
  // Domaine des langues (130 / 300)
  BrancheModele('Langue congolaise', 80),
  BrancheModele('Français', 50),
  // Mathématiques, sciences et technologie (110)
  BrancheModele('Mathématiques', 80),
  BrancheModele("Sciences d'éveil", 20),
  BrancheModele('Technologie', 10),
  // Univers social et environnement (20)
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  // Arts (10)
  BrancheModele('Éducation artistique', 10),
  // Développement personnel (30)
  BrancheModele('Éducation physique et sports', 10),
  BrancheModele('Initiation aux travaux productifs', 10),
  BrancheModele('Religion', 10),
];

const _moyen = [
  // Langues (110 / 310)
  BrancheModele('Langue congolaise', 40),
  BrancheModele('Français', 70),
  // Mathématiques, sciences et technologie (120)
  BrancheModele('Mathématiques', 80),
  BrancheModele('Sciences', 20),
  BrancheModele('Technologie', 20),
  // Univers social et environnement (40)
  BrancheModele('Géographie', 10),
  BrancheModele('Histoire', 10),
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  // Arts (10)
  BrancheModele('Éducation artistique', 10),
  // Développement personnel (30)
  BrancheModele('Éducation physique et sports', 10),
  BrancheModele('Initiation aux travaux productifs', 10),
  BrancheModele('Religion', 10),
];

const _terminal = [
  // Langues (100 / 310)
  BrancheModele('Langue congolaise', 30),
  BrancheModele('Français', 70),
  // Mathématiques, sciences et technologie (130)
  BrancheModele('Mathématiques', 90),
  BrancheModele('Sciences', 20),
  BrancheModele('Technologie', 20),
  // Univers social et environnement (40)
  BrancheModele('Géographie', 10),
  BrancheModele('Histoire', 10),
  BrancheModele('Éducation civique et morale', 10),
  BrancheModele("Éducation pour la santé et l'environnement", 10),
  // Arts (10)
  BrancheModele('Éducation artistique', 10),
  // Développement personnel (30)
  BrancheModele('Éducation physique et sports', 10),
  BrancheModele('Initiation aux travaux productifs', 10),
  BrancheModele('Religion', 10),
];
