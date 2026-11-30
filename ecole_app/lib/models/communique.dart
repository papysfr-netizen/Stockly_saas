import 'package:cloud_firestore/cloud_firestore.dart';

import 'app_user.dart';

/// Communiqué de l'école aux parents, pour toute l'école ([classeId] nul)
/// ou une classe. [envoyes] : élèves dont le parent l'a déjà reçu par
/// WhatsApp ou SMS (identifiants d'élèves, pas de numéros, pour ne pas
/// exposer les coordonnées des familles).
class Communique {
  final String id;
  final String titre;
  final String message;
  final String? classeId;
  final String auteurUid;
  final String auteurNom;
  final DateTime? date;
  final List<String> envoyes;

  const Communique({
    required this.id,
    required this.titre,
    required this.message,
    this.classeId,
    required this.auteurUid,
    this.auteurNom = '',
    this.date,
    this.envoyes = const [],
  });

  factory Communique.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return Communique(
      id: doc.id,
      titre: m['titre'] ?? '',
      message: m['message'] ?? '',
      classeId: m['classeId'],
      auteurUid: m['auteurUid'] ?? '',
      auteurNom: m['auteurNom'] ?? '',
      date: (m['date'] as Timestamp?)?.toDate(),
      envoyes: List<String>.from(m['envoyes'] ?? const []),
    );
  }

  Map<String, dynamic> toMap() => {
        'titre': titre,
        'message': message,
        'classeId': classeId,
        'auteurUid': auteurUid,
        'auteurNom': auteurNom,
      };

  bool modifiablePar(AppUser u) => u.canManageEleves || u.uid == auteurUid;
}

/// Modèles pour démarrer vite un communiqué.
const modelesCommuniques = <(String, String)>[
  ('Assemblée générale des parents',
      'Chers parents, vous êtes conviés à l\'assemblée générale des parents le samedi … à … h, à l\'école. Ordre du jour : … Votre présence est vivement souhaitée.'),
  ('Congé',
      'Chers parents, nous vous informons que les cours seront suspendus du … au … (…). Reprise des cours le … à … h.'),
  ('Proclamation des résultats',
      'Chers parents, la proclamation des résultats aura lieu le … à … h. Les bulletins seront remis aux parents en ordre de paiement.'),
  ('Frais scolaires',
      'Chers parents, nous vous rappelons que la … tranche des frais scolaires est à régler avant le …. Paiement au secrétariat ou par Mobile Money.'),
  ('Réunion de classe',
      'Chers parents, une réunion de la classe aura lieu le … à … h avec le titulaire. Sujet : …'),
];
