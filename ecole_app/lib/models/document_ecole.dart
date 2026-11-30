import 'package:cloud_firestore/cloud_firestore.dart';

import 'app_user.dart';

/// Catégories de la bibliothèque numérique de l'école.
const categoriesDocuments = <(String, String)>[
  ('cours', 'Cours'),
  ('exercices', 'Exercices'),
  ('epreuves', 'Épreuves et corrigés'),
  ('manuels', 'Manuels'),
  ('lecture', 'Lecture'),
  ('autre', 'Autre'),
];

String libelleCategorie(String code) =>
    categoriesDocuments.firstWhere((c) => c.$1 == code, orElse: () => ('autre', 'Autre')).$2;

/// Un document de la bibliothèque : un lien (Google Drive, Dropbox, site…),
/// pour toute l'école ([classeId] nul) ou pour une classe.
class DocumentEcole {
  final String id;
  final String titre;
  final String url;
  final String categorie;
  final String? classeId;
  final String matiere; // branche, texte libre
  final String description;
  final String auteurUid;
  final String auteurNom;
  final DateTime? date;

  const DocumentEcole({
    required this.id,
    required this.titre,
    required this.url,
    this.categorie = 'cours',
    this.classeId,
    this.matiere = '',
    this.description = '',
    required this.auteurUid,
    this.auteurNom = '',
    this.date,
  });

  factory DocumentEcole.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? {};
    return DocumentEcole(
      id: doc.id,
      titre: m['titre'] ?? '',
      url: m['url'] ?? '',
      categorie: m['categorie'] ?? 'autre',
      classeId: m['classeId'],
      matiere: m['matiere'] ?? '',
      description: m['description'] ?? '',
      auteurUid: m['auteurUid'] ?? '',
      auteurNom: m['auteurNom'] ?? '',
      date: (m['date'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'titre': titre,
        'url': url,
        'categorie': categorie,
        'classeId': classeId,
        'matiere': matiere,
        'description': description,
        'auteurUid': auteurUid,
        'auteurNom': auteurNom,
      };

  /// Qui peut modifier ou retirer ce document : son auteur, la direction et
  /// le secrétariat.
  bool modifiablePar(AppUser u) => u.canManageEleves || u.uid == auteurUid;
}

/// Adresse web valide (http ou https).
bool lienValide(String url) {
  final u = Uri.tryParse(url.trim());
  return u != null && (u.scheme == 'https' || u.scheme == 'http') && u.host.contains('.');
}

/// Documents qu'un utilisateur voit : toute l'école + les classes qui le
/// concernent ([classesVisibles] nul = toutes, pour la direction/secrétariat).
List<DocumentEcole> documentsVisibles(List<DocumentEcole> tous, Set<String>? classesVisibles) => [
      for (final d in tous)
        if (d.classeId == null || classesVisibles == null || classesVisibles.contains(d.classeId)) d,
    ];
