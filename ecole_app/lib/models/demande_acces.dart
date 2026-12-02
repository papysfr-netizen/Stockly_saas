import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

/// Demande d'accès d'un parent qui s'est inscrit avec le code de l'école
/// (document = uid du compte). La direction ou le secrétariat la valide.
class DemandeAcces {
  const DemandeAcces({
    required this.uid,
    required this.ecoleId,
    this.nomEcole = '',
    required this.nom,
    required this.identifiant,
    required this.matricule,
    this.enfant = '',
    this.statut = 'attente',
    this.motif = '',
    this.date,
  });
  final String uid;
  final String ecoleId;
  final String nomEcole;
  final String nom;

  /// Téléphone (E.164) ou e-mail du compte.
  final String identifiant;

  /// Matricule de l'enfant, tel que saisi par le parent.
  final String matricule;

  /// Nom de l'enfant, pour aider la vérification.
  final String enfant;
  final String statut; // attente | refusee
  final String motif;
  final DateTime? date;

  bool get refusee => statut == 'refusee';

  factory DemandeAcces.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return DemandeAcces(
      uid: doc.id,
      ecoleId: m['ecoleId'] ?? '',
      nomEcole: m['nomEcole'] ?? '',
      nom: m['nom'] ?? '',
      identifiant: m['identifiant'] ?? '',
      matricule: m['matricule'] ?? '',
      enfant: m['enfant'] ?? '',
      statut: m['statut'] ?? 'attente',
      motif: m['motif'] ?? '',
      date: (m['date'] as Timestamp?)?.toDate(),
    );
  }
}

/// Code d'école à donner aux parents : 8 caractères sans ambiguïté
/// (pas de 0/O, 1/I/L), présenté « ABCD-2345 ».
String genererCodeInscription([Random? alea]) {
  const alphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  final r = alea ?? Random.secure();
  final c = List.generate(8, (_) => alphabet[r.nextInt(alphabet.length)]).join();
  return '${c.substring(0, 4)}-${c.substring(4)}';
}

/// Normalise un code saisi : majuscules, sans espaces, tiret au milieu.
String normaliserCode(String saisi) {
  final c = saisi.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  return c.length == 8 ? '${c.substring(0, 4)}-${c.substring(4)}' : c;
}

/// Compare des matricules saisis à la main (casse, espaces, tirets).
bool memeMatricule(String a, String b) {
  String n(String s) => s.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  return n(a).isNotEmpty && n(a) == n(b);
}
