import 'package:cloud_firestore/cloud_firestore.dart';

/// Conversation entre les parents d'un élève et l'école (id = élève).
class Conversation {
  const Conversation({
    required this.eleveId,
    this.classeId = '',
    this.eleveNom = '',
    this.dernierMessage = '',
    this.dernierAuteur = '',
    this.date,
    this.luParEcole = true,
    this.luParParent = true,
  });
  final String eleveId;
  final String classeId;
  final String eleveNom;
  final String dernierMessage;
  final String dernierAuteur;
  final DateTime? date;
  final bool luParEcole;
  final bool luParParent;

  factory Conversation.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return Conversation(
      eleveId: doc.id,
      classeId: m['classeId'] ?? '',
      eleveNom: m['eleveNom'] ?? '',
      dernierMessage: m['dernierMessage'] ?? '',
      dernierAuteur: m['dernierAuteur'] ?? '',
      date: (m['date'] as Timestamp?)?.toDate(),
      luParEcole: m['luParEcole'] ?? true,
      luParParent: m['luParParent'] ?? true,
    );
  }
}

class Message {
  const Message({
    required this.id,
    required this.texte,
    required this.auteurUid,
    this.auteurNom = '',
    this.deParent = false,
    this.date,
  });
  final String id;
  final String texte;
  final String auteurUid;
  final String auteurNom;

  /// Écrit par un parent (sinon par l'école).
  final bool deParent;
  final DateTime? date;

  factory Message.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return Message(
      id: doc.id,
      texte: m['texte'] ?? '',
      auteurUid: m['auteurUid'] ?? '',
      auteurNom: m['auteurNom'] ?? '',
      deParent: m['deParent'] ?? false,
      // Message tout juste écrit (heure du serveur pas encore reçue) : maintenant.
      date: (m['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

/// Aperçu du dernier message dans la liste des conversations.
String apercu(String texte, {int max = 120}) {
  final t = texte.replaceAll(RegExp(r'\s+'), ' ').trim();
  return t.length <= max ? t : '${t.substring(0, max - 1)}…';
}
