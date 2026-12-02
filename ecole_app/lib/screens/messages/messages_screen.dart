import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../models/app_user.dart';
import '../../models/classe.dart';
import '../../models/eleve.dart';
import '../../models/message.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

String _quand(DateTime? d) {
  if (d == null) return '';
  final now = DateTime.now();
  if (d.year == now.year && d.month == now.month && d.day == now.day) return DateFormat('HH:mm').format(d);
  return DateFormat('d MMM', 'fr_FR').format(d);
}

/// Messagerie : une conversation par élève entre ses parents et l'école.
class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    return me.role == Role.parent ? const _ListeParent() : const _ListeEcole();
  }
}

class _ListeParent extends ConsumerWidget {
  const _ListeParent();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    if (me.eleveIds.isEmpty) {
      return const Center(child: Text("Aucun enfant n'est rattaché à votre compte."));
    }
    return ListView(padding: const EdgeInsets.all(12), children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(4, 0, 4, 8),
        child: Text("Écrivez à l'école au sujet de votre enfant : la direction, le secrétariat et ses enseignants "
            'vous répondent ici.'),
      ),
      for (final id in me.eleveIds)
        Consumer(builder: (context, ref, _) {
          final eleve = ref.watch(eleveProvider(id)).valueOrNull;
          final conv = ref.watch(conversationProvider(id)).valueOrNull;
          if (eleve == null) return const SizedBox.shrink();
          final nonLu = conv?.luParParent == false;
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(eleve.prenom.isEmpty ? '?' : eleve.prenom[0])),
              title: Text(eleve.nomComplet, style: TextStyle(fontWeight: nonLu ? FontWeight.bold : null)),
              subtitle: Text(conv == null ? "Écrire à l'école" : '${conv.dernierAuteur} : ${conv.dernierMessage}',
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: _Pastille(nonLu: nonLu, date: conv?.date),
              onTap: () => ouvrirConversation(context, eleve),
            ),
          );
        }),
    ]);
  }
}

class _ListeEcole extends ConsumerWidget {
  const _ListeEcole();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[];
    final noms = {for (final c in classes) c.id: c.nom};
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _nouveau(context, ref),
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Écrire à un parent'),
      ),
      body: AsyncView(ref.watch(conversationsProvider), (List<Conversation> convs) {
        if (convs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Aucun message. Les parents peuvent écrire à l\'école depuis leur espace ; '
              'vous pouvez aussi écrire à un parent avec le bouton ci-dessous.',
              textAlign: TextAlign.center,
            ),
          );
        }
        return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
          Card(
            child: Column(children: [
              for (final c in convs)
                ListTile(
                  leading: CircleAvatar(child: Text(c.eleveNom.isEmpty ? '?' : c.eleveNom[0])),
                  title: Text('${c.eleveNom}${noms[c.classeId] == null ? '' : ' · ${noms[c.classeId]}'}',
                      style: TextStyle(fontWeight: c.luParEcole ? null : FontWeight.bold)),
                  subtitle: Text('${c.dernierAuteur} : ${c.dernierMessage}', maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: _Pastille(nonLu: !c.luParEcole, date: c.date),
                  onTap: () async {
                    final e = await ref.read(eleveProvider(c.eleveId).future);
                    if (e != null && context.mounted) ouvrirConversation(context, e);
                  },
                ),
            ]),
          ),
        ]);
      }),
    );
  }

  Future<void> _nouveau(BuildContext context, WidgetRef ref) async {
    final me = ref.read(meProvider);
    final tous = await ref.read(elevesProvider(null).future);
    final eleves = [for (final e in tous) if (me.peutAccederClasse(e.classeId)) e];
    if (!context.mounted) return;
    final choisi = await showDialog<Eleve>(context: context, builder: (_) => _ChoixEleve(eleves));
    if (choisi != null && context.mounted) ouvrirConversation(context, choisi);
  }
}

class _Pastille extends StatelessWidget {
  const _Pastille({required this.nonLu, this.date});
  final bool nonLu;
  final DateTime? date;
  @override
  Widget build(BuildContext context) => Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(_quand(date), style: Theme.of(context).textTheme.bodySmall),
        if (nonLu) ...[
          const SizedBox(height: 4),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle),
          ),
        ],
      ]);
}

class _ChoixEleve extends StatefulWidget {
  const _ChoixEleve(this.eleves);
  final List<Eleve> eleves;
  @override
  State<_ChoixEleve> createState() => _ChoixEleveState();
}

class _ChoixEleveState extends State<_ChoixEleve> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    final q = _q.toLowerCase();
    final liste = widget.eleves
        .where((e) => q.isEmpty || '${e.nomComplet} ${e.matricule} ${e.parentNom}'.toLowerCase().contains(q))
        .take(50)
        .toList();
    return AlertDialog(
      title: const Text('Parent de quel élève ?'),
      content: SizedBox(
        width: 420,
        height: 420,
        child: Column(children: [
          TextField(
            autofocus: true,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Nom ou matricule'),
            onChanged: (v) => setState(() => _q = v),
          ),
          Expanded(
            child: ListView(children: [
              for (final e in liste)
                ListTile(
                  dense: true,
                  title: Text(e.nomComplet),
                  subtitle: Text([e.matricule, if (e.parentNom.isNotEmpty) e.parentNom].join(' · ')),
                  onTap: () => Navigator.pop(context, e),
                ),
            ]),
          ),
        ]),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler'))],
    );
  }
}

void ouvrirConversation(BuildContext context, Eleve eleve) =>
    Navigator.push(context, MaterialPageRoute(builder: (_) => ConversationScreen(eleve: eleve)));

/// Fil de messages d'un élève.
class ConversationScreen extends ConsumerStatefulWidget {
  const ConversationScreen({super.key, required this.eleve});
  final Eleve eleve;
  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  final _texte = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Marque la conversation comme lue dès qu'elle contient du non-lu pour moi.
    final parent = ref.read(meProvider).role == Role.parent;
    ref.listenManual(conversationProvider(widget.eleve.id), (_, next) {
      final c = next.valueOrNull;
      if (c != null && (parent ? !c.luParParent : !c.luParEcole)) {
        ref.read(schoolRepoProvider).marquerLu(widget.eleve.id, parent: parent);
      }
    }, fireImmediately: true);
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider);
    final parent = me.role == Role.parent;
    final e = widget.eleve;
    final messages = ref.watch(messagesProvider(e.id));
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(e.nomComplet),
          Text(
            parent ? 'Avec l\'école' : 'Avec ${e.parentNom.isEmpty ? 'le parent' : e.parentNom}',
            style: theme.textTheme.bodySmall,
          ),
        ]),
      ),
      body: Column(children: [
        Expanded(
          child: AsyncView(messages, (List<Message> liste) {
            if (liste.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    parent
                        ? "Posez votre question à l'école (absence, devoirs, frais…)."
                        : 'Écrivez au parent de ${e.prenom}.',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            return ListView(reverse: true, padding: const EdgeInsets.all(12), children: [
              for (final m in liste.reversed) _Bulle(message: m, moi: m.auteurUid == me.uid),
            ]);
          }),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _texte,
                  minLines: 1,
                  maxLines: 5,
                  maxLength: 2000,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Votre message',
                    counterText: '',
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              IconButton.filled(icon: const Icon(Icons.send), tooltip: 'Envoyer', onPressed: _envoyer),
            ]),
          ),
        ),
      ]),
    );
  }

  Future<void> _envoyer() async {
    final texte = _texte.text.trim();
    if (texte.isEmpty) return;
    final me = ref.read(meProvider);
    _texte.clear();
    try {
      await ref.read(schoolRepoProvider).envoyerMessage(
            eleveId: widget.eleve.id,
            classeId: widget.eleve.classeId,
            eleveNom: widget.eleve.nomComplet,
            texte: texte,
            auteurUid: me.uid,
            auteurNom: me.nom,
            deParent: me.role == Role.parent,
          );
    } catch (e) {
      if (mounted) {
        _texte.text = texte;
        showMessage(context, "Message non envoyé : $e", erreur: true);
      }
    }
  }
}

class _Bulle extends StatelessWidget {
  const _Bulle({required this.message, required this.moi});
  final Message message;
  final bool moi;
  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Align(
      alignment: moi ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        decoration: BoxDecoration(
          color: moi ? s.primaryContainer : s.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (!moi)
            Text(message.auteurNom.isEmpty ? (message.deParent ? 'Parent' : 'École') : message.auteurNom,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: s.primary)),
          SelectableText(message.texte),
          const SizedBox(height: 2),
          Text(
            message.date == null ? '' : DateFormat('d MMM, HH:mm', 'fr_FR').format(message.date!),
            style: TextStyle(fontSize: 11, color: s.onSurfaceVariant),
          ),
        ]),
      ),
    );
  }
}
