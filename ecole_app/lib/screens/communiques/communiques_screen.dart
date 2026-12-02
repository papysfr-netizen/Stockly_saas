import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/hors_ligne.dart';
import '../../models/app_user.dart';
import '../../models/classe.dart';
import '../../models/communique.dart';
import '../../providers/providers.dart';
import '../../services/communiques.dart';
import '../../services/rappels.dart';
import '../../widgets/common.dart';
import '../bibliotheque/bibliotheque_screen.dart' show classesBibliothequeProvider;

/// Peut publier ou envoyer un communiqué pour cette cible (null = toute l'école).
bool peutAnnoncer(AppUser me, String? classeId) =>
    me.canManageEleves || (me.role == Role.enseignant && classeId != null && me.classeIds.contains(classeId));

String _cible(Communique c, Map<String, String> noms) =>
    c.classeId == null ? "Toute l'école" : (noms[c.classeId] ?? 'Classe');

class CommuniquesScreen extends ConsumerWidget {
  const CommuniquesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    final visibles = ref.watch(classesBibliothequeProvider);
    final classes = ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[];
    final noms = {for (final c in classes) c.id: c.nom};
    final peutPublier = me.canManageEleves || (me.role == Role.enseignant && me.classeIds.isNotEmpty);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: peutPublier
          ? FloatingActionButton.extended(
              onPressed: () => editerCommunique(context, ref, classes),
              icon: const Icon(Icons.campaign_outlined),
              label: const Text('Nouveau communiqué'),
            )
          : null,
      body: AsyncView(ref.watch(communiquesProvider), (tous) {
        final liste = communiquesVisibles(tous, visibles);
        if (liste.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              peutPublier
                  ? 'Aucun communiqué. Touchez « Nouveau communiqué » pour informer les parents (réunion, congé, frais…).'
                  : "Aucun communiqué de l'école pour le moment.",
              textAlign: TextAlign.center,
            ),
          );
        }
        return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
          for (final c in liste)
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => CommuniqueDetailScreen(communiqueId: c.id))),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(c.titre, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      [
                        _cible(c, noms),
                        if (c.date != null) DateFormat('d MMM yyyy', 'fr_FR').format(c.date!),
                        if (c.auteurNom.isNotEmpty) c.auteurNom,
                      ].join(' · '),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(c.message, maxLines: 4, overflow: TextOverflow.ellipsis),
                  ]),
                ),
              ),
            ),
        ]);
      }),
    );
  }
}

/// Communiqué complet ; pour le personnel, envoi aux parents un par un
/// (WhatsApp ou SMS depuis le téléphone) ou dans un groupe WhatsApp.
class CommuniqueDetailScreen extends ConsumerWidget {
  const CommuniqueDetailScreen({super.key, required this.communiqueId});
  final String communiqueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    final c = ref.watch(communiquesProvider).valueOrNull?.where((x) => x.id == communiqueId).firstOrNull;
    if (c == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Communiqué introuvable.')));
    }
    final ecole = ref.watch(ecoleProvider).valueOrNull;
    final classes = ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[];
    final noms = {for (final x in classes) x.id: x.nom};
    final texte = texteCommunique(c, ecole: ecole?.nom ?? '', classe: c.classeId == null ? null : noms[c.classeId]);
    final envoyer = peutAnnoncer(me, c.classeId);

    return Scaffold(
      appBar: AppBar(title: const Text('Communiqué'), actions: [
        if (c.modifiablePar(me))
          PopupMenuButton<String>(
            onSelected: (a) async {
              if (a == 'modifier') {
                await editerCommunique(context, ref, classes, communique: c);
              } else if (await confirmer(context, 'Supprimer ce communiqué ?') && context.mounted) {
                final ok = await run(context, () => ref.read(schoolRepoProvider).supprimerCommunique(c.id));
                if (ok && context.mounted) Navigator.pop(context);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'modifier', child: Text('Modifier')),
              PopupMenuItem(value: 'supprimer', child: Text('Supprimer')),
            ],
          ),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(c.titre, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          [
            _cible(c, noms),
            if (c.date != null) DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(c.date!),
            if (c.auteurNom.isNotEmpty) c.auteurNom,
          ].join(' · '),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        SelectableText(c.message, style: Theme.of(context).textTheme.bodyLarge),
        if (envoyer) ...[
          const Divider(height: 32),
          _Envoi(communique: c, texte: texte),
        ],
      ]),
    );
  }
}

class _Envoi extends ConsumerWidget {
  const _Envoi({required this.communique, required this.texte});
  final Communique communique;
  final String texte;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = communique;
    final ecole = ref.watch(ecoleProvider).valueOrNull;
    final eleves = ref.watch(elevesProvider(c.classeId)).valueOrNull ?? const [];
    final r = destinatairesCommunique(eleves, c.classeId, indicatif: ecole?.indicatif ?? '+243');
    final faits = r.destinataires.where((d) => d.dejaEnvoye(c)).length;
    final theme = Theme.of(context);

    Future<void> envoyer(Destinataire d, CanalRappel canal) async {
      final ok = await launchUrl(lienRappel(canal, d.telephone, texte), mode: LaunchMode.externalApplication);
      if (!context.mounted) return;
      if (!ok) {
        showMessage(context, "Impossible d'ouvrir ${canal.label} sur cet appareil.", erreur: true);
        return;
      }
      await ecrireOuMettreEnAttente(
          ref.read(schoolRepoProvider).noterCommuniqueEnvoye(c.id, [for (final e in d.eleves) e.id]));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Envoyer aux parents', style: theme.textTheme.titleMedium),
      const SizedBox(height: 4),
      Text(
        '$faits / ${r.destinataires.length} parent(s) prévenu(s). Chaque envoi part de votre téléphone '
        '(WhatsApp ou SMS), gratuitement ou au tarif de votre forfait.',
        style: theme.textTheme.bodySmall,
      ),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        FilledButton.icon(
          onPressed: () => Share.share(texte, subject: c.titre),
          icon: const Icon(Icons.groups_outlined),
          label: const Text('Partager dans un groupe WhatsApp'),
        ),
      ]),
      if (r.sansNumero.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            '${r.sansNumero.length} élève(s) sans numéro de parent valide : ${r.sansNumero.take(5).map((e) => e.nomComplet).join(', ')}${r.sansNumero.length > 5 ? '…' : ''}',
            style: TextStyle(color: theme.colorScheme.error, fontSize: 13),
          ),
        ),
      const SizedBox(height: 8),
      Card(
        child: Column(children: [
          for (final d in r.destinataires)
            ListTile(
              dense: true,
              leading: Icon(d.dejaEnvoye(c) ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: d.dejaEnvoye(c) ? Colors.green : theme.colorScheme.outline),
              title: Text(d.parentNom.isEmpty ? d.telephone : d.parentNom),
              subtitle: Text('${d.eleves.map((e) => e.nomComplet).join(', ')} · ${d.telephone}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                TextButton(
                  style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 6)),
                  onPressed: () => envoyer(d, CanalRappel.whatsapp),
                  child: const Text('WhatsApp'),
                ),
                TextButton(
                  style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 6)),
                  onPressed: () => envoyer(d, CanalRappel.sms),
                  child: const Text('SMS'),
                ),
              ]),
            ),
          if (r.destinataires.isEmpty)
            const Padding(padding: EdgeInsets.all(16), child: Text('Aucun parent avec un numéro de téléphone.')),
        ]),
      ),
    ]);
  }
}

/// Création ou modification d'un communiqué.
Future<void> editerCommunique(BuildContext context, WidgetRef ref, List<Classe> classes,
    {Communique? communique}) async {
  final me = ref.read(meProvider);
  final gestion = me.canManageEleves;
  final cibles = gestion ? classes : classes.where((c) => me.classeIds.contains(c.id)).toList();
  final titre = TextEditingController(text: communique?.titre);
  final message = TextEditingController(text: communique?.message);
  String? classeId = communique != null ? communique.classeId : (gestion ? null : cibles.firstOrNull?.id);

  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(communique == null ? 'Nouveau communiqué' : 'Modifier le communiqué'),
        content: SizedBox(
          width: 480,
          child: ListView(shrinkWrap: true, children: [
            if (communique == null) ...[
              const Text('Partir d\'un modèle :', style: TextStyle(fontSize: 13)),
              const SizedBox(height: 4),
              Wrap(spacing: 6, runSpacing: 4, children: [
                for (final (t, m) in modelesCommuniques)
                  ActionChip(
                    label: Text(t),
                    onPressed: () => setState(() {
                      titre.text = t;
                      message.text = m;
                    }),
                  ),
              ]),
              const SizedBox(height: 8),
            ],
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
            TextField(controller: titre, maxLength: 150, decoration: const InputDecoration(labelText: 'Titre *')),
            TextField(
              controller: message,
              minLines: 4,
              maxLines: 10,
              maxLength: 2000,
              decoration: const InputDecoration(labelText: 'Message *', alignLabelWithHint: true),
            ),
            const Text('Remplacez les « … » par les dates et détails.', style: TextStyle(fontSize: 12)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
          FilledButton(
            onPressed: () {
              if (titre.text.trim().isEmpty || message.text.trim().isEmpty) return;
              if (!gestion && classeId == null) return;
              Navigator.pop(c, true);
            },
            child: const Text('Publier'),
          ),
        ],
      ),
    ),
  );
  if (ok != true || !context.mounted) return;
  await run(
    context,
    () => ref.read(schoolRepoProvider).enregistrerCommunique(Communique(
          id: communique?.id ?? '',
          titre: titre.text.trim(),
          message: message.text.trim(),
          classeId: classeId,
          auteurUid: communique?.auteurUid ?? me.uid,
          auteurNom: communique?.auteurNom ?? me.nom,
        )),
    succes: communique == null
        ? 'Communiqué publié : les parents le voient dans l\'application. Ouvrez-le pour l\'envoyer par WhatsApp ou SMS.'
        : 'Communiqué modifié.',
  );
}
