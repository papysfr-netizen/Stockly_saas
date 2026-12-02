import 'evaluation.dart';

/// Documents officiels du ministère (site edu-nc.gouv.cd, page
/// « Programmes nationaux »). Liens vérifiés le 30/11/2026.
const pageProgrammesNationaux = 'https://edu-nc.gouv.cd/programmes-nationaux';

enum TypeRessource { programme, guide, manuel, option, formation }

extension TypeRessourceX on TypeRessource {
  String get titre => switch (this) {
        TypeRessource.programme => 'Programmes officiels',
        TypeRessource.guide => "Guides de l'enseignant",
        TypeRessource.manuel => "Manuels et cahiers de l'élève",
        TypeRessource.option => 'Programmes des options (humanités)',
        TypeRessource.formation => 'Formation des enseignants',
      };
}

class Ressource {
  const Ressource(this.titre, this.fichier, this.type);
  final String titre;

  /// Chemin sous wp-content/uploads/ du site du ministère, ou adresse complète.
  final String fichier;
  final TypeRessource type;

  String get url => fichier.startsWith('https://') ? fichier : 'https://edu-nc.gouv.cd/wp-content/uploads/$fichier';
}

const _u22 = '2022/09/';
const _u23 = '2023/06/';
const _u24 = '2024/01/';

/// Documents utiles pour une classe, regroupés par type (ordre d'affichage).
List<Ressource> ressourcesPour(Cycle cycle, String niveau) {
  final annee = int.tryParse(RegExp(r'^\d').stringMatch(niveau.trim()) ?? '');
  switch (cycle) {
    case Cycle.maternelle:
      return const [
        Ressource("Recueil de normes de l'enseignement préscolaire (2022)",
            '${_u23}RECUEIL-DE-NORMES-DE-LENSEIGNEMENT-PRESCOLAIRE-EN-REPUBLIQUE-DEMOCRATIQUE-DU-CONGO-06.06.2022-FINAL.pdf',
            TypeRessource.programme),
      ];
    case Cycle.primaire:
      return [
        ..._primaireCommun,
        if (annee != null && annee >= 1 && annee <= 6) _cahierExercices((annee + 1) ~/ 2),
        if (annee != null && annee <= 3) ..._languesPrimaire(annee),
        ..._formation,
      ];
    case Cycle.secondaire:
      final humanite = niveau.toLowerCase().contains('humanit');
      if (!humanite) {
        // 7e et 8e année de l'éducation de base.
        final pe = annee == 8 ? 8 : 7;
        return [..._educationDeBase(pe), ..._secondaireCommun];
      }
      return [
        if (annee != null && annee >= 1 && annee <= 4) ..._humanitesScientifiques(annee),
        ..._secondaireCommun,
        ..._options,
      ];
  }
}

const _primaireCommun = [
  Ressource("Nouveau programme de l'enseignement primaire (livret IFADEM n° 4)",
      '${_u23}IFADEM_RDC-Kinshasa-Livret_4-Nouveau-Programme-Enseignement-Primaire.pdf',
      TypeRessource.programme),
  Ressource('Éducation civique et morale – primaire (2007)',
      '${_u23}EDUCATION-CIVIQUE-ET-MORALE-PRIMAIRE.pdf', TypeRessource.programme),
  Ressource('Informatique – primaire (2007)', '${_u23}INFORMATIQUE-ENSEIGEMENT-PRIMAIRE.pdf',
      TypeRessource.programme),
];

/// Cahiers d'exercices officiels du primaire, un par degré (DIPROMAD, 2020).
Ressource _cahierExercices(int degre) {
  final (nom, slug) = switch (degre) {
    1 => ('élémentaire (1re et 2e années)', 'elementaire-du-primaire-1ere-et-2eme-annees-primaire'),
    2 => ('moyen (3e et 4e années)', 'moyen-du-primaire-3eme-et-4eme-annees-primaire'),
    _ => ('terminal (5e et 6e années)', 'terminal-du-primaire-5eme-et-6eme-annees-primaire'),
  };
  return Ressource("Cahier d'exercices – degré $nom",
      'https://edu-nc.gouv.cd/documentation/cahier-dexercices-degre-$slug/download', TypeRessource.manuel);
}

const _formation = [
  Ressource('IFADEM n° 1 : enseigner la langue nationale',
      '${_u23}IFADEM_RDC-Kinshasa-livret_No-1_Enseigner-la-Langue-Nationale.pdf', TypeRessource.formation),
  Ressource('IFADEM n° 2 : bilinguisme', '${_u23}IFADEM_RDC-Kinshasa-Livret_No-2_BILINGUISME.pdf',
      TypeRessource.formation),
  Ressource('IFADEM : compétences de production orale',
      '${_u23}IFADEM_RDC-Kinshasa-Livret_2-Competences-Production-Orales.pdf', TypeRessource.formation),
  Ressource('IFADEM : compréhension et production écrites',
      '${_u23}IFADEM_RDC-Kinshasa-Livret_3-Competences-Comprehension-Production-Ecrites.pdf',
      TypeRessource.formation),
];

/// Manuels, cahiers et guides de langues (1re à 3e année).
/// Le manuel de kiswahili de 1re année pointe vers le fichier ciluba sur le
/// site, et celui de 3e année est introuvable (404) : ils sont omis.
List<Ressource> _languesPrimaire(int annee) {
  const langues = ['Ciluba', 'Kiswahili', 'Lingala'];
  final a = '${annee}e-Annee';
  final libelle = annee == 1 ? '1re année' : '${annee}e année';
  return [
    for (final l in langues)
      Ressource('Guide de l\'enseignant – $l, $libelle', '${_u22}Guide-de-lenseignant-_$a-$l.pdf',
          TypeRessource.guide),
    Ressource('Guide de l\'enseignant – Français${annee < 3 ? ' oral' : ''}, $libelle',
        '${_u22}Guide-de-lenseignant-_$a-Francais${annee < 3 ? '-oral' : ''}.pdf', TypeRessource.guide),
    for (final l in langues)
      if (!(l == 'Kiswahili' && annee != 2))
        Ressource('Manuel de l\'élève – $l, $libelle', '${_u22}Manuel-de-leleve-_-$a-$l.pdf',
            TypeRessource.manuel),
    if (annee == 3)
      const Ressource("Manuel de l'élève – Français, 3e année", '${_u22}Manuel-de-leleve-_-3e-Annee-Francais.pdf',
          TypeRessource.manuel),
    for (final l in langues)
      Ressource('Cahier de l\'élève – $l, $libelle', '${_u22}Cahier-de-leleve-_-$a-$l.pdf',
          TypeRessource.manuel),
    if (annee == 3)
      const Ressource("Cahier de l'élève – Français, 3e année", '${_u22}Cahier-de-leleve-_-3e-Annee-Francais.pdf',
          TypeRessource.manuel),
  ];
}

List<Ressource> _educationDeBase(int pe) {
  final classe = '${pe}e année EB';
  final p8 = pe == 8;
  String f(String base) => p8 ? '$base-16062019_DIPROMAD_MEPSP.pdf' : '$base.pdf';
  return [
    Ressource('Mathématiques – $classe', '$_u22${f(p8 ? 'PE8-MATH' : 'PE7-MATH')}', TypeRessource.programme),
    Ressource('Sciences de la vie et de la terre – $classe', '$_u22${f('PE$pe-SVT')}', TypeRessource.programme),
    Ressource('Sciences physiques, technologie et TIC – $classe', '$_u22${f('PE$pe-SPTTIC')}',
        TypeRessource.programme),
    Ressource('Guide – Mathématiques, $classe',
        p8 ? '${_u22}GUIDE-PE8-MATHs-116062019_DIPROMAD_MEPSP.pdf' : '${_u22}GUIDE-PE7-MATH_COMPLET.pdf',
        TypeRessource.guide),
    Ressource('Guide – SVT, $classe', '$_u22${f('GUIDE-PE$pe-SVT')}', TypeRessource.guide),
    Ressource('Guide – Sciences physiques, technologie et TIC, $classe', '$_u22${f('GUIDE-PE$pe-SPTTIC')}',
        TypeRessource.guide),
  ];
}

/// 1re à 4e humanité scientifique (3e à 6e secondaire, fichiers « PE3 » à « PE6 »).
List<Ressource> _humanitesScientifiques(int h) {
  final sec = h + 2;
  final classe = '${h == 1 ? '1re' : '${h}e'} humanité scientifique';
  final prog = 'MEPST_Programmes-Educatifs_${sec}e-Sec_$h-HS';
  return [
    Ressource('Mathématiques – $classe', '$_u22${prog}_MATH.pdf', TypeRessource.programme),
    Ressource('Sciences de la vie et de la terre – $classe', '$_u22${prog}_SVT.pdf', TypeRessource.programme),
    Ressource('Sciences physiques et TIC – $classe', '$_u22${prog}_SPTIC.pdf', TypeRessource.programme),
    Ressource('Guide – Mathématiques, $classe',
        sec == 3 ? '${_u22}MEPST_GUIDE_-PE3_MATH.pdf' : '${_u22}MEPST_GUIDE_PE${sec}_MATH.pdf',
        TypeRessource.guide),
    Ressource('Guide – SVT, $classe', '${_u22}MEPST_GUIDE_PE${sec}_SVT.pdf', TypeRessource.guide),
    Ressource('Guide – Sciences physiques et TIC, $classe', '${_u22}MEPST_GUIDE_PE${sec}_SPTIC.pdf',
        TypeRessource.guide),
  ];
}

const _secondaireCommun = [
  Ressource('Éducation civique et morale – secondaire', '${_u23}EDUCATION-CIVIQUE-ET-MORALE-SECONDAIRE.pdf',
      TypeRessource.programme),
  Ressource('Informatique – secondaire', '${_u23}INFORMATIQUE-ENSEIGNEMENT-SECONDAIRE.pdf',
      TypeRessource.programme),
  Ressource('Géographie – programme national (2005)', '${_u23}GEOGRAPHIE.pdf', TypeRessource.programme),
  Ressource('Histoire – secondaire (2005)', '${_u23}HISTOIRE.pdf', TypeRessource.programme),
];

const _options = [
  Ressource('Commerciale et gestion', '${_u23}Curriculum-Commerciale-et-Gestion.pdf', TypeRessource.option),
  Ressource('Secrétariat – administration', '${_u23}CURRICULUM-LIVRABLE-SECRETARIAT-ADMINISTRATION.pdf',
      TypeRessource.option),
  Ressource('Pédagogie (psychopédagogie)', '${_u23}PSYCHOPEDAGOGIE.pdf', TypeRessource.option),
  Ressource('Humanités pédagogiques rénovées (HPR)', '${_u24}PROGRAMME-HPR.pdf', TypeRessource.option),
  Ressource('Électricité', '${_u23}ELECTRICITE.pdf', TypeRessource.option),
  Ressource('Électronique', '${_u23}ELECTRONIQUE.pdf', TypeRessource.option),
  Ressource('Pétrochimie', '${_u23}PETROCHIMIE.pdf', TypeRessource.option),
];
