import 'package:intl/intl.dart';

import '../core/format.dart';
import 'scolarite.dart';

/// Catégorie de frais de l'école (inscription, tranche de minerval, frais
/// d'examen…), avec sa date limite de paiement.
class Rubrique {
  const Rubrique({required this.id, required this.nom, this.echeance});
  final String id;
  final String nom;
  final DateTime? echeance;

  factory Rubrique.fromMap(Map<String, dynamic> m) => Rubrique(
        id: m['id'] ?? '',
        nom: m['nom'] ?? '',
        echeance: DateTime.tryParse(m['echeance'] ?? ''),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'nom': nom,
        if (echeance != null) 'echeance': DateFormat('yyyy-MM-dd').format(echeance!),
      };
}

/// Rubriques habituelles en RD Congo, datées sur l'année scolaire qui
/// commence en septembre de [anneeDebut].
List<Rubrique> rubriquesModele(int anneeDebut) => [
      Rubrique(id: 'inscription', nom: "Frais d'inscription", echeance: DateTime(anneeDebut, 9, 15)),
      Rubrique(id: 'tranche1', nom: 'Minerval — 1re tranche', echeance: DateTime(anneeDebut, 10, 31)),
      Rubrique(id: 'tranche2', nom: 'Minerval — 2e tranche', echeance: DateTime(anneeDebut + 1, 1, 31)),
      Rubrique(id: 'tranche3', nom: 'Minerval — 3e tranche', echeance: DateTime(anneeDebut + 1, 4, 30)),
      Rubrique(id: 'examen', nom: "Frais d'examen", echeance: DateTime(anneeDebut + 1, 5, 15)),
    ];

// ------------------------------------------------------------------
// Devises
// ------------------------------------------------------------------

const devisesRdc = ['USD', 'CDF'];

/// Convertit [montant] de [de] vers [vers] avec [tauxCdf] francs congolais
/// pour 1 dollar. Sans taux, ou entre devises non gérées, rend le montant.
double convertir(double montant, {required String de, required String vers, required double tauxCdf}) {
  if (de == vers || tauxCdf <= 0) return montant;
  if (de == 'CDF' && vers == 'USD') return montant / tauxCdf;
  if (de == 'USD' && vers == 'CDF') return montant * tauxCdf;
  return montant;
}

/// Arrondi au centime (USD) ou au franc (CDF).
double arrondir(double v, String devise) =>
    devise == 'CDF' ? v.roundToDouble() : (v * 100).roundToDouble() / 100;

/// « 50 000 CDF (taux 2 850) » quand le versement n'est pas dans la devise
/// de l'école ; sinon vide.
String detailVersement(Paiement p, String deviseEcole) {
  if (p.devise.isEmpty || p.devise == deviseEcole || p.montantVerse == null) return '';
  return '${formatMontant(p.montantVerse!, devise: p.devise)} (taux ${NumberFormat('#,##0.##', 'fr_FR').format(p.taux)})';
}

// ------------------------------------------------------------------
// Situation par rubrique
// ------------------------------------------------------------------

class LigneFrais {
  LigneFrais(this.libelle, this.du, this.paye, {this.echeance, this.rubriqueId});
  final String libelle;
  final String? rubriqueId; // nul = arriéré
  final double du;
  double paye;
  final DateTime? echeance;

  double get reste => du - paye > 0.004 ? du - paye : 0;
  bool enRetard(DateTime jour) =>
      reste > 0 && (rubriqueId == null || (echeance != null && jour.isAfter(DateTime(echeance!.year, echeance!.month, echeance!.day, 23, 59))));
}

/// Ce que l'élève doit et a payé, rubrique par rubrique.
/// Un paiement rattaché à une rubrique va d'abord à celle-ci (l'excédent
/// rejoint le reste) ; les autres paiements couvrent d'abord l'arriéré,
/// puis les rubriques par ordre d'échéance.
List<LigneFrais> situationFrais({
  required List<Rubrique> rubriques,
  required Map<String, double> montants,
  required Iterable<Paiement> paiements,
  double arriere = 0,
}) {
  final tries = [...rubriques]..sort((a, b) =>
      (a.echeance ?? DateTime(9999)).compareTo(b.echeance ?? DateTime(9999)));
  final lignes = <LigneFrais>[
    if (arriere > 0) LigneFrais('Arriéré des années précédentes', arriere, 0),
    for (final r in tries)
      if ((montants[r.id] ?? 0) > 0) LigneFrais(r.nom, montants[r.id]!, 0, echeance: r.echeance, rubriqueId: r.id),
  ];
  var libre = 0.0;
  for (final p in paiements) {
    final cible = lignes.where((l) => l.rubriqueId != null && l.rubriqueId == p.rubriqueId).firstOrNull;
    if (cible == null) {
      libre += p.montant;
      continue;
    }
    final pris = p.montant < cible.reste ? p.montant : cible.reste;
    cible.paye += pris;
    libre += p.montant - pris;
  }
  for (final l in lignes) {
    if (libre <= 0) break;
    final pris = libre < l.reste ? libre : l.reste;
    l.paye += pris;
    libre -= pris;
  }
  return lignes;
}
