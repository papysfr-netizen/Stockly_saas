import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/evaluation.dart';
import '../../core/ressources_rdc.dart';
import '../../models/app_user.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

/// Un niveau d'enseignement (cycle + niveau RDC).
typedef Niveau = ({Cycle cycle, String niveau});

/// Documents officiels du ministère (programmes, guides, manuels) par niveau.
class RessourcesScreen extends ConsumerStatefulWidget {
  const RessourcesScreen({super.key});

  @override
  ConsumerState<RessourcesScreen> createState() => _RessourcesScreenState();
}

class _RessourcesScreenState extends ConsumerState<RessourcesScreen> {
  Niveau? _choix;

  static final List<Niveau> _tous = [
    for (final c in Cycle.values)
      for (final n in c.niveauxRdc) (cycle: c, niveau: n),
  ];

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider);
    final classes = me.role == Role.parent
        ? const []
        : (ref.watch(classesProvider).valueOrNull ?? const []);
    // Niveaux des classes de l'utilisateur, proposés en raccourcis.
    final mesNiveaux = <Niveau>[
      for (final n in _tous)
        if (classes.any((c) => c.cycle == n.cycle && c.niveau == n.niveau)) n,
    ];
    final choix = _choix ?? (mesNiveaux.isNotEmpty ? mesNiveaux.first : _tous[3]);
    final docs = ressourcesPour(choix.cycle, choix.niveau);
    final scheme = Theme.of(context).colorScheme;

    return ListView(padding: const EdgeInsets.all(12), children: [
      Text(
        'Programmes, guides et manuels publiés gratuitement par le ministère de l\'Éducation '
        '(edu-nc.gouv.cd). Les documents s\'ouvrent en PDF.',
        style: TextStyle(color: scheme.onSurfaceVariant),
      ),
      const SizedBox(height: 12),
      if (mesNiveaux.length > 1) ...[
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (final n in mesNiveaux)
            ChoiceChip(
              label: Text(n.niveau),
              selected: n == choix,
              onSelected: (_) => setState(() => _choix = n),
            ),
        ]),
        const SizedBox(height: 8),
      ],
      DropdownButtonFormField<Niveau>(
        initialValue: choix,
        isExpanded: true,
        decoration: const InputDecoration(labelText: 'Niveau', border: OutlineInputBorder()),
        items: [
          for (final n in _tous)
            DropdownMenuItem(value: n, child: Text('${n.cycle.label} – ${n.niveau}')),
        ],
        onChanged: (n) => setState(() => _choix = n),
      ),
      const SizedBox(height: 8),
      for (final type in TypeRessource.values)
        if (docs.any((d) => d.type == type)) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
            child: Text(type.titre, style: Theme.of(context).textTheme.titleMedium),
          ),
          Card(
            child: Column(children: [
              for (final d in docs.where((d) => d.type == type))
                ListTile(
                  dense: true,
                  leading: Icon(Icons.picture_as_pdf_outlined, color: scheme.error),
                  title: Text(d.titre),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _ouvrir(d.url),
                ),
            ]),
          ),
        ],
      if (choix.cycle == Cycle.primaire && docs.every((d) => d.type != TypeRessource.manuel))
        const Padding(
          padding: EdgeInsets.all(8),
          child: Text('Le ministère ne publie en ligne les manuels de langues que de la 1re à la 3e année.'),
        ),
      const SizedBox(height: 12),
      TextButton.icon(
        onPressed: () => _ouvrir(pageProgrammesNationaux),
        icon: const Icon(Icons.public),
        label: const Text('Tous les programmes nationaux sur le site du ministère'),
      ),
    ]);
  }

  Future<void> _ouvrir(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Impossible d\'ouvrir le lien.', erreur: true);
  }
}
