import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/format.dart';

const categoriesDepenses = [
  'Salaires et primes',
  'Fournitures et matériel didactique',
  'Loyer, eau et électricité',
  'Entretien et réparations',
  'Transport et déplacements',
  'Frais administratifs (EPST, taxes)',
  'Communication et internet',
  'Autre',
];

/// Sortie d'argent de l'école.
class Depense {
  const Depense({
    required this.id,
    required this.date,
    required this.libelle,
    required this.montant,
    required this.devise,
    this.categorie = 'Autre',
    this.mode = 'Espèces',
    this.beneficiaire = '',
    this.reference = '',
    this.saisiPar = '',
  });
  final String id;
  final DateTime date;
  final String libelle;

  /// Montant dans [devise] (celle dans laquelle l'argent est sorti).
  final double montant;
  final String devise;
  final String categorie;
  final String mode; // Espèces, M-Pesa…, Virement bancaire
  final String beneficiaire;
  final String reference;
  final String saisiPar;

  factory Depense.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return Depense(
      id: doc.id,
      date: readDate(m['date']) ?? DateTime.now(),
      libelle: m['libelle'] ?? '',
      montant: readDouble(m['montant']),
      devise: m['devise'] ?? 'USD',
      categorie: m['categorie'] ?? 'Autre',
      mode: m['mode'] ?? 'Espèces',
      beneficiaire: m['beneficiaire'] ?? '',
      reference: m['reference'] ?? '',
      saisiPar: m['saisiPar'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'date': Timestamp.fromDate(date),
        'libelle': libelle,
        'montant': montant,
        'devise': devise,
        'categorie': categorie,
        'mode': mode,
        'beneficiaire': beneficiaire,
        'reference': reference,
        'saisiPar': saisiPar,
      };
}

/// Arrêté de caisse d'un jour : solde attendu et argent compté, par devise.
class ArreteCaisse {
  const ArreteCaisse({required this.jour, required this.attendu, required this.compte, this.par = '', this.note = ''});
  final String jour; // yyyy-MM-dd (id du document)
  final Map<String, double> attendu;
  final Map<String, double> compte;
  final String par;
  final String note;

  double ecart(String devise) => (compte[devise] ?? 0) - (attendu[devise] ?? 0);

  factory ArreteCaisse.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    Map<String, double> lire(Object? x) => {
          for (final e in ((x as Map?) ?? const {}).entries) e.key as String: (e.value as num).toDouble(),
        };
    return ArreteCaisse(
      jour: doc.id,
      attendu: lire(m['attendu']),
      compte: lire(m['compte']),
      par: m['par'] ?? '',
      note: m['note'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {'attendu': attendu, 'compte': compte, 'par': par, 'note': note};
}
