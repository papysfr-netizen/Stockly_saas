import 'evaluation.dart';

/// Calendrier scolaire officiel 2026-2027 (MINEDU-NC, Kinshasa, 26 juin 2026).
/// Source : https://edu-nc.gouv.cd/calendrier-scolaire
const anneeCalendrier = '2026-2027';
const sourceCalendrier = 'https://edu-nc.gouv.cd/calendrier-scolaire';

enum TypeEvenement { periode, examen, proclamation, conge, ferie, evenement }

extension TypeEvenementX on TypeEvenement {
  String get label => switch (this) {
        TypeEvenement.periode => 'Période',
        TypeEvenement.examen => 'Examens',
        TypeEvenement.proclamation => 'Proclamation',
        TypeEvenement.conge => 'Congé',
        TypeEvenement.ferie => 'Jour férié',
        TypeEvenement.evenement => 'Événement',
      };
}

class Evenement {
  const Evenement(this.titre, this.debut, this.type, {DateTime? fin, this.cycles = const {}}) : fin = fin ?? debut;
  final String titre;
  final DateTime debut;
  final DateTime fin; // inclus
  final TypeEvenement type;

  /// Cycles concernés ; vide = tous.
  final Set<Cycle> cycles;

  bool concerne(Set<Cycle> c) => cycles.isEmpty || c.isEmpty || cycles.intersection(c).isNotEmpty;
  bool enCours(DateTime jour) => !_j(jour).isBefore(debut) && !_j(jour).isAfter(fin);
  bool estPasse(DateTime jour) => _j(jour).isAfter(fin);
  int joursAvant(DateTime jour) => debut.difference(_j(jour)).inDays;
}

DateTime _j(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _d(int a, int m, int j) => DateTime(a, m, j);

const _mat = {Cycle.maternelle};
const _pri = {Cycle.primaire};
const _sec = {Cycle.secondaire};
const _matPri = {Cycle.maternelle, Cycle.primaire};

final List<Evenement> calendrierOfficiel = List.unmodifiable(<Evenement>[
  // ---- Toute l'année
  Evenement('Rentrée scolaire 2026-2027', _d(2026, 9, 1), TypeEvenement.evenement),
  Evenement('Élection des comités d\'élèves', _d(2026, 10, 5), TypeEvenement.evenement),
  Evenement('Transmission des rapports de rentrée aux bureaux de proximité', _d(2026, 10, 9), TypeEvenement.evenement),
  Evenement('Assemblée générale des parents', _d(2026, 10, 10), TypeEvenement.evenement),
  Evenement('Assemblée générale des parents', _d(2027, 2, 6), TypeEvenement.evenement),
  Evenement('Assemblée générale des parents', _d(2027, 5, 15), TypeEvenement.evenement),
  Evenement('Semaine nationale de guidance', _d(2027, 2, 15), TypeEvenement.evenement, fin: _d(2027, 2, 19), cycles: {Cycle.primaire, Cycle.secondaire}),
  Evenement('Semaine de la Citoyenneté', _d(2027, 2, 22), TypeEvenement.evenement, fin: _d(2027, 2, 27), cycles: {Cycle.primaire, Cycle.secondaire}),
  Evenement('Semaine de la Science et des Technologies', _d(2027, 4, 6), TypeEvenement.evenement, fin: _d(2027, 4, 10), cycles: {Cycle.primaire, Cycle.secondaire}),
  Evenement('Clôture de l\'année scolaire', _d(2027, 7, 2), TypeEvenement.proclamation),
  Evenement('Rentrée scolaire 2027-2028', _d(2027, 9, 1), TypeEvenement.evenement),

  // ---- Congés et vacances (communs, sauf le 1er semestre du secondaire)
  Evenement('Congé de détente', _d(2026, 11, 5), TypeEvenement.conge, fin: _d(2026, 11, 7)),
  Evenement('Vacances de Noël', _d(2026, 12, 23), TypeEvenement.conge, fin: _d(2027, 1, 9)),
  Evenement('Congé de détente', _d(2027, 2, 18), TypeEvenement.conge, fin: _d(2027, 2, 20)),
  Evenement('Vacances de Pâques', _d(2027, 3, 22), TypeEvenement.conge, fin: _d(2027, 4, 3)),

  // ---- Maternelle (192 jours)
  Evenement('1re période', _d(2026, 9, 1), TypeEvenement.periode, fin: _d(2026, 11, 4), cycles: _mat),
  Evenement("Cartes d'appréciation périodique", _d(2026, 11, 14), TypeEvenement.proclamation, cycles: _mat),
  Evenement('2e période', _d(2026, 11, 9), TypeEvenement.periode, fin: _d(2026, 12, 22), cycles: _mat),
  Evenement("Évaluation du niveau d'éveil (1er trimestre)", _d(2026, 12, 10), TypeEvenement.examen, fin: _d(2026, 12, 17), cycles: _mat),
  Evenement('Proclamation du 1er trimestre', _d(2026, 12, 22), TypeEvenement.proclamation, cycles: _mat),
  Evenement('3e période', _d(2027, 1, 11), TypeEvenement.periode, fin: _d(2027, 2, 17), cycles: _mat),
  Evenement("Cartes d'appréciation périodique", _d(2027, 2, 27), TypeEvenement.proclamation, cycles: _mat),
  Evenement('4e période', _d(2027, 2, 22), TypeEvenement.periode, fin: _d(2027, 3, 20), cycles: _mat),
  Evenement("Évaluation du niveau d'éveil (2e trimestre)", _d(2027, 3, 9), TypeEvenement.examen, fin: _d(2027, 3, 16), cycles: _mat),
  Evenement('Proclamation du 2e trimestre', _d(2027, 3, 20), TypeEvenement.proclamation, cycles: _mat),
  Evenement('5e période', _d(2027, 4, 5), TypeEvenement.periode, fin: _d(2027, 5, 21), cycles: _mat),
  Evenement("Cartes d'appréciation périodique", _d(2027, 5, 29), TypeEvenement.proclamation, cycles: _mat),
  Evenement('6e période', _d(2027, 5, 24), TypeEvenement.periode, fin: _d(2027, 7, 2), cycles: _mat),
  Evenement("Évaluation du niveau d'éveil (3e trimestre)", _d(2027, 6, 11), TypeEvenement.examen, fin: _d(2027, 6, 18), cycles: _mat),
  Evenement('Proclamation et certificats de fin du cycle maternel', _d(2027, 7, 2), TypeEvenement.proclamation, cycles: _mat),

  // ---- Primaire (222 jours)
  Evenement('1re période', _d(2026, 9, 1), TypeEvenement.periode, fin: _d(2026, 11, 4), cycles: _pri),
  Evenement('Proclamation de la 1re période', _d(2026, 11, 14), TypeEvenement.proclamation, cycles: _pri),
  Evenement('2e période', _d(2026, 11, 9), TypeEvenement.periode, fin: _d(2026, 12, 22), cycles: _pri),
  Evenement('Examens du 1er trimestre', _d(2026, 12, 10), TypeEvenement.examen, fin: _d(2026, 12, 17), cycles: _pri),
  Evenement('Proclamation du 1er trimestre', _d(2026, 12, 22), TypeEvenement.proclamation, cycles: _pri),
  Evenement('3e période', _d(2027, 1, 11), TypeEvenement.periode, fin: _d(2027, 2, 17), cycles: _pri),
  Evenement('Proclamation de la 3e période', _d(2027, 2, 27), TypeEvenement.proclamation, cycles: _pri),
  Evenement('4e période', _d(2027, 2, 22), TypeEvenement.periode, fin: _d(2027, 3, 20), cycles: _pri),
  Evenement('Examens du 2e trimestre', _d(2027, 3, 9), TypeEvenement.examen, fin: _d(2027, 3, 16), cycles: _pri),
  Evenement('Proclamation du 2e trimestre', _d(2027, 3, 20), TypeEvenement.proclamation, cycles: _pri),
  Evenement('5e période', _d(2027, 4, 5), TypeEvenement.periode, fin: _d(2027, 5, 22), cycles: _pri),
  Evenement('Proclamation de la 5e période', _d(2027, 5, 29), TypeEvenement.proclamation, cycles: _pri),
  Evenement('6e période', _d(2027, 5, 24), TypeEvenement.periode, fin: _d(2027, 7, 2), cycles: _pri),
  Evenement("ENAFEP (Examen national de fin d'études primaires)", _d(2027, 6, 8), TypeEvenement.examen, fin: _d(2027, 6, 9), cycles: _pri),
  Evenement('Examens du 3e trimestre', _d(2027, 6, 11), TypeEvenement.examen, fin: _d(2027, 6, 18), cycles: _pri),
  Evenement('Proclamation des résultats et remise des bulletins', _d(2027, 7, 2), TypeEvenement.proclamation, cycles: _matPri),

  // ---- Secondaire et technique (222 jours)
  Evenement('1re période', _d(2026, 9, 1), TypeEvenement.periode, fin: _d(2026, 11, 4), cycles: _sec),
  Evenement('Proclamation de la 1re période', _d(2026, 11, 14), TypeEvenement.proclamation, cycles: _sec),
  Evenement('2e période', _d(2026, 11, 9), TypeEvenement.periode, fin: _d(2027, 2, 17), cycles: _sec),
  Evenement('Stage des filières techniques (niveaux 1-3)', _d(2026, 12, 4), TypeEvenement.evenement, fin: _d(2026, 12, 21), cycles: _sec),
  Evenement("Épreuve préliminaire de l'Examen d'État", _d(2027, 2, 13), TypeEvenement.examen, cycles: _sec),
  Evenement('Examens du 1er semestre', _d(2027, 2, 9), TypeEvenement.examen, fin: _d(2027, 2, 17), cycles: _sec),
  Evenement('Proclamation du 1er semestre', _d(2027, 2, 27), TypeEvenement.proclamation, cycles: _sec),
  Evenement('3e période', _d(2027, 2, 22), TypeEvenement.periode, fin: _d(2027, 4, 24), cycles: _sec),
  Evenement('Stage des élèves-maîtres et des filières techniques (niveau 4)', _d(2027, 2, 22), TypeEvenement.evenement, fin: _d(2027, 4, 12), cycles: _sec),
  Evenement('Stage des filières techniques (niveaux 1-3)', _d(2027, 4, 7), TypeEvenement.evenement, fin: _d(2027, 4, 23), cycles: _sec),
  Evenement('Proclamation de la 3e période', _d(2027, 4, 29), TypeEvenement.proclamation, cycles: _sec),
  Evenement('4e période', _d(2027, 4, 26), TypeEvenement.periode, fin: _d(2027, 7, 2), cycles: _sec),
  Evenement("Examen d'État et JUNACYC : épreuves hors session (rédaction, dissertation)", _d(2027, 5, 3), TypeEvenement.examen, cycles: _sec),
  Evenement('Épreuves traditionnelles des options techniques', _d(2027, 5, 4), TypeEvenement.examen, cycles: _sec),
  Evenement("Examen d'État : oraux de français et d'anglais", _d(2027, 5, 5), TypeEvenement.examen, fin: _d(2027, 5, 8), cycles: _sec),
  Evenement('Épreuve de pratique professionnelle', _d(2027, 5, 10), TypeEvenement.examen, fin: _d(2027, 5, 18), cycles: _sec),
  Evenement('Examens du 2e semestre', _d(2027, 5, 24), TypeEvenement.examen, fin: _d(2027, 6, 1), cycles: _sec),
  Evenement("TENASOSP (Test national de sélection et d'orientation)", _d(2027, 6, 3), TypeEvenement.examen, fin: _d(2027, 6, 4), cycles: _sec),
  Evenement('1re délibération', _d(2027, 6, 10), TypeEvenement.proclamation, cycles: _sec),
  Evenement('Examens de repêchage', _d(2027, 6, 15), TypeEvenement.examen, fin: _d(2027, 6, 16), cycles: _sec),
  Evenement('2e délibération', _d(2027, 6, 18), TypeEvenement.proclamation, cycles: _sec),
  Evenement("Examen d'État et JUNACYC : session ordinaire", _d(2027, 6, 21), TypeEvenement.examen, fin: _d(2027, 6, 24), cycles: _sec),
  Evenement('Proclamation officielle des résultats', _d(2027, 7, 2), TypeEvenement.proclamation, cycles: _sec),

  // ---- Jours fériés légaux (Ordonnance n° 23-042 du 30 mars 2023)
  Evenement('Fête de la Nativité', _d(2026, 12, 25), TypeEvenement.ferie),
  Evenement('Fête du Nouvel An', _d(2027, 1, 1), TypeEvenement.ferie),
  Evenement("Martyrs de l'Indépendance", _d(2027, 1, 4), TypeEvenement.ferie),
  Evenement('Anniversaire de la mort du Président Laurent-Désiré Kabila', _d(2027, 1, 16), TypeEvenement.ferie),
  Evenement('Anniversaire de la mort de Patrice Emery Lumumba', _d(2027, 1, 17), TypeEvenement.ferie),
  Evenement('Combat de Simon Kimbangu et de la Conscience africaine', _d(2027, 4, 6), TypeEvenement.ferie),
  Evenement('Fête du Travail', _d(2027, 5, 1), TypeEvenement.ferie),
  Evenement('Journée des FARDC', _d(2027, 5, 17), TypeEvenement.ferie),
  Evenement("Fête de l'Indépendance", _d(2027, 6, 30), TypeEvenement.ferie),
  Evenement('Fête des Parents', _d(2027, 8, 1), TypeEvenement.ferie),
]..sort((a, b) => a.debut.compareTo(b.debut)));

/// Événements pour les cycles de l'école ([cycles] vide = tous).
List<Evenement> calendrierPour(Set<Cycle> cycles) =>
    [for (final e in calendrierOfficiel) if (e.concerne(cycles)) e];

/// Ce qui se passe aujourd'hui (hors périodes, affichées à part) et les
/// prochains événements.
({List<Evenement> periodes, List<Evenement> aujourdhui, List<Evenement> prochains}) prochainesEtapes(
    Set<Cycle> cycles, DateTime jour, {int nombre = 4}) {
  final tous = calendrierPour(cycles);
  return (
    periodes: [for (final e in tous) if (e.type == TypeEvenement.periode && e.enCours(jour)) e],
    aujourdhui: [for (final e in tous) if (e.type != TypeEvenement.periode && e.enCours(jour)) e],
    prochains: [
      for (final e in tous)
        if (e.type != TypeEvenement.periode && e.joursAvant(jour) > 0) e,
    ].take(nombre).toList(),
  );
}

/// Le calendrier intégré couvre-t-il encore cette date ?
bool calendrierAJour(DateTime jour) => !jour.isAfter(DateTime(2027, 8, 31));
