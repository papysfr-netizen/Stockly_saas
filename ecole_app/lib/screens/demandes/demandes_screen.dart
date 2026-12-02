import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/telephone.dart';
import '../../models/classe.dart';
import '../../models/demande_acces.dart';
import '../../models/ecole.dart';
import '../../models/eleve.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';

/// Texte à envoyer aux parents pour qu'ils s'inscrivent.
String messageCodeInscription(Ecole ecole) =>
    'Bonjour, pour suivre la scolarité de votre enfant à ${ecole.nom} (notes, absences, paiements, messages) : '
    "ouvrez l'application, connectez-vous avec votre numéro de téléphone, choisissez « Je suis parent » "
    'et saisissez le code école ${ecole.codeInscription} et le matricule de votre enfant (sur son reçu ou sa fiche). '
    "L'école validera votre demande.";

/// Carte des paramètres (direction) : code d'inscription des parents.
class CodeInscriptionCard extends ConsumerWidget {
  const CodeInscriptionCard({super.key, required this.ecole});
  final Ecole ecole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ecole.codeInscription;
    final repo = ref.read(schoolRepoProvider);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Inscription des parents par code', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text(
            "Les parents s'inscrivent eux-mêmes avec ce code et le matricule de leur enfant ; "
            'la direction ou le secrétariat valide chaque demande.',
          ),
          const SizedBox(height: 12),
          if (code.isEmpty)
            FilledButton.icon(
              onPressed: () => run(context, () => repo.activerCodeInscription(nomEcole: ecole.nom),
                  succes: "Code créé : donnez-le aux parents."),
              icon: const Icon(Icons.vpn_key_outlined),
              label: const Text('Créer le code de l\'école'),
            )
          else ...[
            SelectableText(code, style: theme.textTheme.headlineSmall?.copyWith(letterSpacing: 2)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              FilledButton.icon(
                onPressed: () => Share.share(messageCodeInscription(ecole)),
                icon: const Icon(Icons.share),
                label: const Text('Envoyer aux parents'),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  if (await confirmer(context, "Générer un nouveau code ? L'ancien ne fonctionnera plus.") &&
                      context.mounted) {
                    await run(context, () => repo.activerCodeInscription(nomEcole: ecole.nom, ancien: code),
                        succes: 'Nouveau code créé.');
                  }
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Nouveau code'),
              ),
              TextButton(
                onPressed: () async {
                  if (await confirmer(context, 'Désactiver l\'inscription par code ?') && context.mounted) {
                    await run(context, () => repo.desactiverCodeInscription(code));
                  }
                },
                child: const Text('Désactiver'),
              ),
            ]),
          ],
        ]),
      ),
    );
  }
}

/// Bandeau « N demandes d'accès en attente » (tableau de bord).
class DemandesBanniere extends ConsumerWidget {
  const DemandesBanniere({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = (ref.watch(demandesAccesProvider).valueOrNull ?? const []).where((d) => !d.refusee).length;
    if (n == 0) return const SizedBox.shrink();
    return Card(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: ListTile(
        leading: Badge(label: Text('$n'), child: const Icon(Icons.how_to_reg_outlined)),
        title: Text('$n demande${n > 1 ? 's' : ''} d\'accès de parent${n > 1 ? 's' : ''} à valider'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DemandesScreen())),
      ),
    );
  }
}

/// Validation des demandes d'accès des parents.
class DemandesScreen extends ConsumerWidget {
  const DemandesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eleves = ref.watch(elevesProvider(null)).valueOrNull ?? const <Eleve>[];
    final classes = ref.watch(toutesClassesProvider).valueOrNull ?? const <Classe>[];
    final noms = {for (final c in classes) c.id: c.nom};
    final indicatif = ref.watch(ecoleProvider).valueOrNull?.indicatif ?? '+243';
    return Scaffold(
      appBar: AppBar(title: const Text("Demandes d'accès des parents")),
      body: AsyncView(ref.watch(demandesAccesProvider), (List<DemandeAcces> demandes) {
        final liste = demandes.where((d) => !d.refusee).toList();
        if (liste.isEmpty) return const Center(child: Text('Aucune demande en attente.'));
        return ListView(padding: const EdgeInsets.all(12), children: [
          for (final d in liste)
            _Demande(demande: d, eleves: eleves, noms: noms, indicatif: indicatif),
        ]);
      }),
    );
  }
}

class _Demande extends ConsumerWidget {
  const _Demande({required this.demande, required this.eleves, required this.noms, required this.indicatif});
  final DemandeAcces demande;
  final List<Eleve> eleves;
  final Map<String, String> noms;
  final String indicatif;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = demande;
    final theme = Theme.of(context);
    final eleve = eleves.where((e) => memeMatricule(e.matricule, d.matricule)).firstOrNull;
    final telFiche = eleve == null ? null : normaliserTelephone(eleve.parentTelephone, indicatif: indicatif);
    final emailFiche = eleve?.parentEmail.toLowerCase();
    final concordance = eleve != null && (telFiche == d.identifiant || (emailFiche != null && emailFiche == d.identifiant));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(d.nom, style: theme.textTheme.titleMedium),
          Text('${d.identifiant}${d.date == null ? '' : ' · ${DateFormat('d MMM yyyy', 'fr_FR').format(d.date!)}'}',
              style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          Text('Enfant indiqué : ${d.enfant.isEmpty ? '—' : d.enfant} · matricule ${d.matricule}'),
          const SizedBox(height: 4),
          if (eleve == null)
            Text('Aucun élève avec ce matricule.', style: TextStyle(color: theme.colorScheme.error))
          else ...[
            Text('Élève trouvé : ${eleve.nomComplet} (${noms[eleve.classeId] ?? ''})',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              concordance
                  ? '✓ Le numéro correspond à celui du parent sur la fiche.'
                  : 'Parent sur la fiche : ${eleve.parentNom.isEmpty ? '—' : eleve.parentNom}, '
                      '${eleve.parentTelephone.isEmpty ? 'sans numéro' : eleve.parentTelephone}. Vérifiez avant d\'accepter.',
              style: TextStyle(color: concordance ? Colors.green : theme.colorScheme.tertiary, fontSize: 13),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            FilledButton(
              onPressed: eleve == null
                  ? null
                  : () async {
                      if (!concordance &&
                          !await confirmer(context,
                              'Le numéro ne correspond pas à la fiche. Donner accès à ${eleve.nomComplet} à ${d.nom} ?')) {
                        return;
                      }
                      if (context.mounted) {
                        await run(context, () => ref.read(schoolRepoProvider).accepterDemande(d, eleve.id),
                            succes: '${d.nom} a maintenant accès au suivi de ${eleve.prenom}.');
                      }
                    },
              child: const Text('Accepter'),
            ),
            OutlinedButton(onPressed: () => _refuser(context, ref), child: const Text('Refuser')),
          ]),
        ]),
      ),
    );
  }

  Future<void> _refuser(BuildContext context, WidgetRef ref) async {
    final motif = TextEditingController(text: 'Matricule introuvable : merci de passer au secrétariat.');
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Refuser la demande'),
        content: TextField(controller: motif, maxLines: 3, decoration: const InputDecoration(labelText: 'Motif (vu par le parent)')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Refuser')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await run(context, () => ref.read(schoolRepoProvider).refuserDemande(demande.uid, motif.text.trim()));
    }
  }
}
