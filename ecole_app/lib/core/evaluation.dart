// Systèmes d'évaluation pris en charge.
//
// RD Congo (par défaut) : l'année compte deux semestres ; chacun a deux
// périodes et un examen. Chaque branche a un « maxima » de points par
// période ; l'examen vaut le double. Les résultats sont des pourcentages.
//
// Trimestres sur 20 (Congo-Brazzaville, Côte d'Ivoire…) : trois trimestres,
// notes sur 20 pondérées par des coefficients.

enum SystemeEvaluation { rdc, trimestres }

extension SystemeEvaluationX on SystemeEvaluation {
  String get label => switch (this) {
        SystemeEvaluation.rdc => 'RD Congo (périodes et examens)',
        SystemeEvaluation.trimestres => 'Trimestres, notes sur 20',
      };
  static SystemeEvaluation parse(String? v) =>
      SystemeEvaluation.values.firstWhere((s) => s.name == v, orElse: () => SystemeEvaluation.rdc);
}

enum Cycle { maternelle, primaire, secondaire }

extension CycleX on Cycle {
  String get label => switch (this) {
        Cycle.maternelle => 'Maternelle',
        Cycle.primaire => 'Primaire',
        Cycle.secondaire => 'Secondaire',
      };
  static Cycle parse(String? v) => Cycle.values.firstWhere((c) => c.name == v, orElse: () => Cycle.primaire);

  /// Niveaux proposés à la création d'une classe (RD Congo).
  List<String> get niveauxRdc => switch (this) {
        Cycle.maternelle => ['1re maternelle', '2e maternelle', '3e maternelle'],
        Cycle.primaire => ['1re année', '2e année', '3e année', '4e année', '5e année', '6e année'],
        Cycle.secondaire => [
            '7e année (EB)',
            '8e année (EB)',
            '1re humanité',
            '2e humanité',
            '3e humanité',
            '4e humanité',
          ],
      };
}

class Periode {
  const Periode(this.code, this.label, {this.examen = false, this.bloc = 0});
  final String code;
  final String label;
  final bool examen;

  /// Trimestre (primaire, maternelle) ou semestre (secondaire) de la période :
  /// 1 à 3, ou 0 dans le système « trimestres sur 20 ».
  final int bloc;
}

/// RD Congo, calendrier scolaire officiel (MINEDU-NC) :
/// * primaire : 3 trimestres de 2 périodes, chacun clos par un examen ;
/// * secondaire et technique : 2 semestres de 2 périodes + examen,
///   puis 1re délibération, examens de repêchage et 2e délibération ;
/// * maternelle : 3 trimestres de 2 périodes, évalués en cotes.
const _p1 = Periode('P1', '1re période', bloc: 1);
const _p2 = Periode('P2', '2e période', bloc: 1);
const _p3 = Periode('P3', '3e période', bloc: 2);
const _p4 = Periode('P4', '4e période', bloc: 2);
const _p5 = Periode('P5', '5e période', bloc: 3);
const _p6 = Periode('P6', '6e période', bloc: 3);
const _ex1s = Periode('EX1', 'Examen 1er semestre', examen: true, bloc: 1);
const _ex2s = Periode('EX2', 'Examen 2e semestre', examen: true, bloc: 2);
const _ex1t = Periode('EX1', 'Examen 1er trimestre', examen: true, bloc: 1);
const _ex2t = Periode('EX2', 'Examen 2e trimestre', examen: true, bloc: 2);
const _ex3t = Periode('EX3', 'Examen 3e trimestre', examen: true, bloc: 3);

/// Les blocs sont des semestres au secondaire, des trimestres ailleurs.
bool enSemestres(Cycle c) => c == Cycle.secondaire;

/// « 1er trimestre », « 2e semestre »…
String nomBloc(Cycle c, int n) => '${n == 1 ? '1er' : '${n}e'} ${enSemestres(c) ? 'semestre' : 'trimestre'}';

/// Titre de la colonne de total d'un bloc : « TOT. S1 », « TOT. T2 »…
String totalBloc(Cycle c, int n) => 'TOT. ${enSemestres(c) ? 'S' : 'T'}$n';

/// Périodes évaluées selon le système et le cycle.
List<Periode> periodesPour(SystemeEvaluation s, Cycle c) {
  if (s == SystemeEvaluation.trimestres) {
    return const [Periode('T1', '1er trimestre'), Periode('T2', '2e trimestre'), Periode('T3', '3e trimestre')];
  }
  return switch (c) {
    Cycle.maternelle => const [_p1, _p2, _p3, _p4, _p5, _p6],
    Cycle.primaire => const [_p1, _p2, _ex1t, _p3, _p4, _ex2t, _p5, _p6, _ex3t],
    Cycle.secondaire => const [_p1, _p2, _ex1s, _p3, _p4, _ex2s],
  };
}

/// Regroupement de périodes pour un résultat : une période, un trimestre ou
/// semestre, l'année.
class Vue {
  const Vue(this.label, this.codes);
  final String label;
  final List<String> codes;
}

List<Vue> vuesPour(SystemeEvaluation s, Cycle c) {
  final periodes = periodesPour(s, c);
  final blocs = {for (final p in periodes) if (p.bloc > 0) p.bloc};
  return [
    for (final p in periodes) Vue(p.label, [p.code]),
    if (s == SystemeEvaluation.rdc && c != Cycle.maternelle)
      for (final b in blocs) Vue(nomBloc(c, b), [for (final p in periodes) if (p.bloc == b) p.code]),
    Vue('Année (total général)', [for (final p in periodes) p.code]),
  ];
}

/// Cotes de la maternelle.
const cotesMaternelle = <(String, String)>[
  ('A', 'Acquis'),
  ('ECA', "En cours d'acquisition"),
  ('NA', 'Non acquis'),
];

/// Échelle pour l'application et la conduite.
const echelleComportement = ['Élite', 'Très bon', 'Bon', 'Assez bon', 'Médiocre', 'Mauvais'];
