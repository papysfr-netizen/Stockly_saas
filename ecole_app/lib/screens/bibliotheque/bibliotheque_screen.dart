import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/app_user.dart';
import '../../models/classe.dart';
import '../../models/document_ecole.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import '../ressources/ressources_screen.dart';

/// Bibliothèque numérique : documents de l'école et ressources du ministère.
class BibliothequeScreen extends StatelessWidget {
  const BibliothequeScreen({super.key});

  @override
  Widget build(BuildContext context) => const DefaultTabController(
        length: 2,
        child: Column(children: [
          TabBar(tabs: [Tab(text: "Documents de l'école"), Tab(text: 'Ministère')]),
          Expanded(child: TabBarView(children: [DocumentsEcoleTab(), RessourcesScreen()])),
        ]),
      );
}

/// Classes dont l'utilisateur voit les documents (nul = toutes).
final classesBibliothequeProvider = Provider<Set<String>?>((ref) {
  final me = ref.watch(meProvider);
  return switch (me.role) {
    Role.admin || Role.secretariat => null,
    Role.enseignant => me.classeIds.toSet(),
    Role.parent || Role.eleve => {
        for (final id in me.eleveIds)
          if (ref.watch(eleveProvider(id)).valueOrNull?.classeId case final c?) c,
      },
  };
});

class DocumentsEcoleTab extends ConsumerStatefulWidget {
  const DocumentsEcoleTab({super.key});
  @override
  ConsumerState<DocumentsEcoleTab> createState() => _DocumentsEcoleTabState();
}

class _DocumentsEcoleTabState extends ConsumerState<DocumentsEcoleTab> {
  String _recherche = '';
  String? _classe; // null = tout ; '' = toute l'école
  String? _categorie;

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider);
    final visibles = ref.watch(classesBibliothequeProvider);
    final classes = [
      for (final c in ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[])
        if (visibles == null || visibles.contains(c.id)) c,
    ];
    final noms = {for (final c in classes) c.id: c.nom};
    final peutAjouter = me.canManageEleves || (me.role == Role.enseignant && me.classeIds.isNotEmpty);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: peutAjouter
          ? FloatingActionButton.extended(
              onPressed: () => editerDocument(context, ref, classes: classes),
              icon: const Icon(Icons.add_link),
              label: const Text('Ajouter'),
            )
          : null,
      body: AsyncView(ref.watch(documentsProvider), (tous) {
        final q = _recherche.trim().toLowerCase();
        final docs = documentsVisibles(tous, visibles).where((d) {
          if (_classe != null && (d.classeId ?? '') != _classe) return false;
          if (_categorie != null && d.categorie != _categorie) return false;
          if (q.isEmpty) return true;
          return '${d.titre} ${d.matiere} ${d.description}'.toLowerCase().contains(q);
        }).toList();

        return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
          TextField(
            decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search), hintText: 'Rechercher (titre, branche…)', border: OutlineInputBorder()),
            onChanged: (v) => setState(() => _recherche = v),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              _filtre('Toutes les classes', _classe == null, () => _classe = null),
              _filtre("Toute l'école", _classe == '', () => _classe = ''),
              for (final c in classes) _filtre(c.nom, _classe == c.id, () => _classe = c.id),
            ]),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              _filtre('Tout', _categorie == null, () => _categorie = null),
              for (final (code, nom) in categoriesDocuments)
                _filtre(nom, _categorie == code, () => _categorie = code),
            ]),
          ),
          const SizedBox(height: 8),
          if (docs.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                tous.isEmpty
                    ? "La bibliothèque est vide.${peutAjouter ? ' Ajoutez un premier document avec le bouton « Ajouter ».' : ''}"
                    : 'Aucun document ne correspond.',
                textAlign: TextAlign.center,
              ),
            )
          else
            Card(
              child: Column(children: [
                for (final d in docs) _tuile(context, me, d, noms, classes),
              ]),
            ),
        ]);
      }),
    );
  }

  Widget _filtre(String label, bool actif, VoidCallback choisir) => Padding(
        padding: const EdgeInsets.only(right: 6, top: 4),
        child: FilterChip(label: Text(label), selected: actif, onSelected: (_) => setState(choisir)),
      );

  Widget _tuile(BuildContext context, AppUser me, DocumentEcole d, Map<String, String> noms, List<Classe> classes) {
    final details = [
      d.classeId == null ? "Toute l'école" : (noms[d.classeId] ?? 'Classe'),
      if (d.matiere.isNotEmpty) d.matiere,
      libelleCategorie(d.categorie),
    ].join(' · ');
    final auteur = [
      if (d.auteurNom.isNotEmpty) d.auteurNom,
      if (d.date != null) DateFormat('dd/MM/yyyy').format(d.date!),
    ].join(', ');
    return ListTile(
      leading: Icon(_icone(d.categorie), color: Theme.of(context).colorScheme.primary),
      title: Text(d.titre),
      subtitle: Text([details, if (d.description.isNotEmpty) d.description, if (auteur.isNotEmpty) 'Ajouté par $auteur']
          .join('\n')),
      isThreeLine: d.description.isNotEmpty || auteur.isNotEmpty,
      onTap: () => _ouvrir(d.url),
      trailing: PopupMenuButton<String>(
        onSelected: (a) async {
          switch (a) {
            case 'partager':
              await Share.share('${d.titre}\n${d.url}', subject: d.titre);
            case 'modifier':
              await editerDocument(context, ref, classes: classes, document: d);
            case 'retirer':
              if (await confirmer(context, 'Retirer « ${d.titre} » de la bibliothèque ?') && context.mounted) {
                await run(context, () => ref.read(schoolRepoProvider).supprimerDocument(d.id), succes: 'Document retiré.');
              }
          }
        },
        itemBuilder: (_) => [
          const PopupMenuItem(value: 'partager', child: Text('Partager le lien (WhatsApp…)')),
          if (d.modifiablePar(me)) ...[
            const PopupMenuItem(value: 'modifier', child: Text('Modifier')),
            const PopupMenuItem(value: 'retirer', child: Text('Retirer')),
          ],
        ],
      ),
    );
  }

  IconData _icone(String c) => switch (c) {
        'cours' => Icons.school_outlined,
        'exercices' => Icons.edit_note,
        'epreuves' => Icons.assignment_outlined,
        'manuels' => Icons.menu_book_outlined,
        'lecture' => Icons.auto_stories_outlined,
        _ => Icons.description_outlined,
      };

  Future<void> _ouvrir(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, "Impossible d'ouvrir le lien.", erreur: true);
  }
}

/// Ajout ou modification d'un document. [classes] : celles où l'utilisateur
/// peut publier (la direction et le secrétariat peuvent aussi publier pour
/// toute l'école).
Future<void> editerDocument(BuildContext context, WidgetRef ref,
    {required List<Classe> classes, DocumentEcole? document}) async {
  final me = ref.read(meProvider);
  final gestion = me.canManageEleves;
  final cibles = gestion ? classes : classes.where((c) => me.classeIds.contains(c.id)).toList();
  final titre = TextEditingController(text: document?.titre);
  final lien = TextEditingController(text: document?.url);
  final matiere = TextEditingController(text: document?.matiere);
  final description = TextEditingController(text: document?.description);
  var categorie = document?.categorie ?? 'cours';
  String? classeId = document != null ? document.classeId : (gestion ? null : cibles.firstOrNull?.id);
  String? erreur;

  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(document == null ? 'Ajouter un document' : 'Modifier le document'),
        content: SizedBox(
          width: 460,
          child: ListView(shrinkWrap: true, children: [
            TextField(controller: titre, decoration: const InputDecoration(labelText: 'Titre *')),
            const SizedBox(height: 8),
            TextField(
              controller: lien,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(labelText: 'Lien du document *', hintText: 'https://…', errorText: erreur),
            ),
            const ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text('Comment obtenir un lien ?', style: TextStyle(fontSize: 14)),
              children: [
                Text(
                  '1. Mettez le fichier (PDF, Word, photo…) sur Google Drive depuis votre téléphone.\n'
                  '2. Touchez ⋮ → Partager → Accès général : « Tous les utilisateurs disposant du lien ».\n'
                  '3. Touchez « Copier le lien » et collez-le ici.\n'
                  'Un lien vers un site (YouTube, site du ministère…) fonctionne aussi.',
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 8),
              ],
            ),
            DropdownButtonFormField<String>(
              initialValue: categorie,
              decoration: const InputDecoration(labelText: 'Catégorie'),
              items: [for (final (code, nom) in categoriesDocuments) DropdownMenuItem(value: code, child: Text(nom))],
              onChanged: (v) => setState(() => categorie = v ?? categorie),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              initialValue: classeId,
              decoration: const InputDecoration(labelText: 'Pour'),
              items: [
                if (gestion) const DropdownMenuItem<String?>(value: null, child: Text("Toute l'école")),
                for (final cl in cibles) DropdownMenuItem<String?>(value: cl.id, child: Text(cl.nom)),
              ],
              onChanged: (v) => setState(() => classeId = v),
            ),
            const SizedBox(height: 8),
            TextField(controller: matiere, decoration: const InputDecoration(labelText: 'Branche (facultatif)')),
            const SizedBox(height: 8),
            TextField(
              controller: description,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Description (facultatif)'),
            ),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
          FilledButton(
            onPressed: () {
              if (titre.text.trim().isEmpty) return;
              if (!lienValide(lien.text)) {
                setState(() => erreur = 'Collez une adresse qui commence par https://');
                return;
              }
              if (!gestion && classeId == null) return;
              Navigator.pop(c, true);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    ),
  );
  if (ok != true || !context.mounted) return;
  await run(
    context,
    () => ref.read(schoolRepoProvider).enregistrerDocument(DocumentEcole(
          id: document?.id ?? '',
          titre: titre.text.trim(),
          url: lien.text.trim(),
          categorie: categorie,
          classeId: classeId,
          matiere: matiere.text.trim(),
          description: description.text.trim(),
          auteurUid: document?.auteurUid ?? me.uid,
          auteurNom: document?.auteurNom ?? me.nom,
        )),
    succes: document == null ? 'Document ajouté à la bibliothèque.' : 'Document modifié.',
  );
}
