import '../core/telephone.dart';
import '../models/communique.dart';
import '../models/eleve.dart';

/// Un parent à prévenir : son numéro et ses enfants concernés.
class Destinataire {
  Destinataire(this.telephone, this.parentNom, this.eleves);
  final String telephone; // E.164
  final String parentNom;
  final List<Eleve> eleves;

  bool dejaEnvoye(Communique c) => eleves.every((e) => c.envoyes.contains(e.id));
}

/// Parents à prévenir, un par numéro (les frères et sœurs sont regroupés).
/// [sansNumero] : élèves dont le parent n'a pas de numéro valide.
({List<Destinataire> destinataires, List<Eleve> sansNumero}) destinatairesCommunique(
    List<Eleve> eleves, String? classeId, {required String indicatif}) {
  final parTel = <String, Destinataire>{};
  final sansNumero = <Eleve>[];
  for (final e in eleves) {
    if (classeId != null && e.classeId != classeId) continue;
    final tel = normaliserTelephone(e.parentTelephone, indicatif: indicatif);
    if (tel == null) {
      sansNumero.add(e);
      continue;
    }
    parTel.putIfAbsent(tel, () => Destinataire(tel, e.parentNom, [])).eleves.add(e);
  }
  final liste = parTel.values.toList()
    ..sort((a, b) => a.eleves.first.nomComplet.compareTo(b.eleves.first.nomComplet));
  return (destinataires: liste, sansNumero: sansNumero);
}

/// Texte envoyé par WhatsApp ou SMS.
String texteCommunique(Communique c, {required String ecole, String? classe}) => [
      '$ecole${classe == null ? '' : ' — $classe'}',
      c.titre.toUpperCase(),
      '',
      c.message.trim(),
      if (c.auteurNom.isNotEmpty) ...['', c.auteurNom],
    ].join('\n');

/// Communiqués visibles : toute l'école + les classes de l'utilisateur
/// ([classes] nul = toutes).
List<Communique> communiquesVisibles(List<Communique> tous, Set<String>? classes) => [
      for (final c in tous)
        if (c.classeId == null || classes == null || classes.contains(c.classeId)) c,
    ];
