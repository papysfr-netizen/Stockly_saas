import 'package:cloud_firestore/cloud_firestore.dart';

/// Décision du conseil de classe pour un élève.
enum Decision { admis, repechage, ajourne, abandon }

extension DecisionX on Decision {
  String get label => switch (this) {
        Decision.admis => 'Admis(e)',
        Decision.repechage => 'Repêchage',
        Decision.ajourne => 'Ajourné(e) — redouble',
        Decision.abandon => 'Abandon',
      };
  String get court => switch (this) {
        Decision.admis => 'Admis',
        Decision.repechage => 'Repêchage',
        Decision.ajourne => 'Ajourné',
        Decision.abandon => 'Abandon',
      };
  static Decision? parse(String? v) => Decision.values.where((d) => d.name == v).firstOrNull;
}

/// Décision d'un élève : celle de la 1re délibération, les branches de
/// repêchage et leurs notes, puis la décision de la 2e délibération.
class DecisionEleve {
  const DecisionEleve(this.decision, {this.branches = const [], this.notesRepechage = const {}, this.finale});
  final Decision decision;

  /// Branches à repasser (identifiants), si [decision] = repêchage.
  final List<String> branches;

  /// Note obtenue à l'examen de repêchage, par branche.
  final Map<String, double> notesRepechage;

  /// Décision après le repêchage (admis ou ajourné).
  final Decision? finale;

  /// Décision qui compte pour le passage de classe (nulle tant que le
  /// repêchage n'est pas tranché).
  Decision? get effective => decision == Decision.repechage ? finale : decision;

  factory DecisionEleve.fromMap(Map<String, dynamic> m) => DecisionEleve(
        DecisionX.parse(m['decision']) ?? Decision.admis,
        branches: List<String>.from(m['branches'] ?? const []),
        notesRepechage: {
          for (final e in ((m['notesRepechage'] as Map?) ?? const {}).entries)
            e.key as String: (e.value as num).toDouble(),
        },
        finale: DecisionX.parse(m['finale']),
      );

  Map<String, dynamic> toMap() => {
        'decision': decision.name,
        if (branches.isNotEmpty) 'branches': branches,
        if (notesRepechage.isNotEmpty) 'notesRepechage': notesRepechage,
        if (finale != null) 'finale': finale!.name,
      };

  DecisionEleve copier({Decision? decision, List<String>? branches, Map<String, double>? notesRepechage, Decision? finale, bool effacerFinale = false}) =>
      DecisionEleve(
        decision ?? this.decision,
        branches: branches ?? this.branches,
        notesRepechage: notesRepechage ?? this.notesRepechage,
        finale: effacerFinale ? null : (finale ?? this.finale),
      );
}

/// Délibération d'une classe pour une année (document = id de la classe).
class Deliberation {
  const Deliberation({required this.classeId, required this.annee, this.decisions = const {}, this.date});
  final String classeId;
  final String annee;
  final Map<String, DecisionEleve> decisions;
  final DateTime? date;

  factory Deliberation.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return Deliberation(
      classeId: doc.id,
      annee: m['annee'] ?? '',
      decisions: {
        for (final e in ((m['decisions'] as Map?) ?? const {}).entries)
          e.key as String: DecisionEleve.fromMap(Map<String, dynamic>.from(e.value as Map)),
      },
      date: (m['date'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'annee': annee,
        'decisions': {for (final e in decisions.entries) e.key: e.value.toMap()},
      };
}
