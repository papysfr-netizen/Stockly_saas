import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../models/app_user.dart';
import '../../models/demande_acces.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'login_screen.dart';

final _maDemandeProvider = StreamProvider.autoDispose<DemandeAcces?>((ref) => ref.watch(authRepoProvider).maDemande());
final _inviteProvider = StreamProvider.autoDispose<bool>((ref) => ref.watch(authRepoProvider).inviteParEcole());

enum _Choix { parent, ecole }

/// Affiché quand le compte est authentifié (e-mail ou téléphone) mais n'a pas
/// encore de profil : on rejoint l'école qui a invité ; un parent peut aussi
/// demander l'accès avec le code de l'école ; ou l'on crée une école.
class FinaliserProfilScreen extends ConsumerStatefulWidget {
  const FinaliserProfilScreen({super.key});
  @override
  ConsumerState<FinaliserProfilScreen> createState() => _FinaliserProfilScreenState();
}

class _FinaliserProfilScreenState extends ConsumerState<FinaliserProfilScreen> {
  final _nom = TextEditingController();
  final _ecole = TextEditingController();
  final _code = TextEditingController();
  final _matricule = TextEditingController();
  final _enfant = TextEditingController();
  late final Future<Invitation?> _invitation = ref.read(authRepoProvider).invitationPourMoi();
  _Choix? _choix;
  bool _busy = false;

  Future<void> _action(Future<void> Function() f) async {
    setState(() => _busy = true);
    try {
      await f();
    } catch (e) {
      if (mounted) showMessage(context, messageAuth(e), erreur: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _rejoindre() => _action(() => ref.read(authRepoProvider).finaliserProfil(nom: _nom.text));

  Future<void> _creerEcole() async {
    if (_nom.text.trim().isEmpty || _ecole.text.trim().isEmpty) {
      showMessage(context, "Indiquez votre nom et celui de l'école.", erreur: true);
      return;
    }
    await _action(() => ref.read(authRepoProvider).finaliserProfil(nom: _nom.text, nomEcole: _ecole.text));
  }

  Future<void> _demander() async {
    if (_nom.text.trim().isEmpty || _code.text.trim().isEmpty || _matricule.text.trim().isEmpty) {
      showMessage(context, 'Indiquez votre nom, le code école et le matricule de votre enfant.', erreur: true);
      return;
    }
    await _action(() async {
      final ecole = await ref.read(authRepoProvider).demanderAcces(
          code: _code.text, nom: _nom.text, matricule: _matricule.text, enfant: _enfant.text);
      if (mounted) showMessage(context, 'Demande envoyée à $ecole.');
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final identifiant = user?.phoneNumber ?? user?.email ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenue'), actions: [
        TextButton(onPressed: () => ref.read(authRepoProvider).deconnexion(), child: const Text('Se déconnecter')),
      ]),
      body: FutureBuilder<Invitation?>(
        future: _invitation,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final inv = snap.data;
          if (inv != null && _nom.text.isEmpty) _nom.text = inv.nom;
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text('Connecté avec $identifiant', textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  if (inv != null) ..._invite(inv) else _sansInvitation(),
                ]),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _invite(Invitation inv) => [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Vous êtes invité(e) par votre école en tant que « ${inv.role.label} ». "
                'Confirmez votre nom pour accéder à votre espace.'),
          ),
        ),
        const SizedBox(height: 16),
        TextField(controller: _nom, decoration: const InputDecoration(labelText: 'Votre nom complet')),
        const SizedBox(height: 20),
        FilledButton(onPressed: _busy ? null : _rejoindre, child: const Text('Rejoindre mon école')),
      ];

  Widget _sansInvitation() {
    final demande = ref.watch(_maDemandeProvider).valueOrNull;
    final accepte = ref.watch(_inviteProvider).valueOrNull ?? false;
    final theme = Theme.of(context);

    if (accepte) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Card(
          child: ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("L'école a validé votre demande"),
            subtitle: Text('Vous pouvez accéder au suivi de votre enfant.'),
          ),
        ),
        const SizedBox(height: 12),
        TextField(controller: _nom, decoration: const InputDecoration(labelText: 'Votre nom complet')),
        const SizedBox(height: 16),
        FilledButton(onPressed: _busy ? null : _rejoindre, child: const Text('Accéder à mon espace')),
      ]);
    }

    if (demande != null && !demande.refusee) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.hourglass_top),
                const SizedBox(width: 8),
                Expanded(child: Text('Demande en attente', style: theme.textTheme.titleMedium)),
              ]),
              const SizedBox(height: 8),
              Text('Envoyée à ${demande.nomEcole}'
                  '${demande.date == null ? '' : ' le ${DateFormat('d MMMM yyyy', 'fr_FR').format(demande.date!)}'}'
                  ' pour l\'élève de matricule ${demande.matricule}.'),
              const SizedBox(height: 6),
              const Text("Dès que l'école l'aura validée, cet écran vous laissera entrer. "
                  'Vous pouvez fermer l\'application en attendant.'),
            ]),
          ),
        ),
        TextButton(
          onPressed: _busy ? null : () => _action(() => ref.read(authRepoProvider).annulerDemande()),
          child: const Text('Annuler la demande'),
        ),
      ]);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (demande?.refusee ?? false)
        Card(
          color: theme.colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Votre demande à ${demande!.nomEcole} a été refusée."
                '${demande.motif.isEmpty ? '' : '\nMotif : ${demande.motif}'}\nVous pouvez corriger et renvoyer.'),
          ),
        ),
      const Text("Aucune invitation n'est associée à ce compte. Que souhaitez-vous faire ?"),
      const SizedBox(height: 12),
      SegmentedButton<_Choix>(
        emptySelectionAllowed: true,
        segments: const [
          ButtonSegment(value: _Choix.parent, icon: Icon(Icons.family_restroom), label: Text('Je suis parent')),
          ButtonSegment(value: _Choix.ecole, icon: Icon(Icons.school_outlined), label: Text('Je crée une école')),
        ],
        selected: {if (_choix != null) _choix!},
        onSelectionChanged: (s) => setState(() => _choix = s.firstOrNull),
      ),
      const SizedBox(height: 16),
      if (_choix == _Choix.parent) ...[
        const Text("Demandez le code de l'école au secrétariat. Le matricule de votre enfant figure sur ses reçus."),
        const SizedBox(height: 12),
        TextField(controller: _nom, decoration: const InputDecoration(labelText: 'Votre nom complet')),
        TextField(
          controller: _code,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Code école', hintText: 'ABCD-2345'),
        ),
        TextField(
          controller: _matricule,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Matricule de votre enfant', hintText: 'EL2026-00012'),
        ),
        TextField(controller: _enfant, decoration: const InputDecoration(labelText: "Nom de l'enfant (facultatif)")),
        const SizedBox(height: 20),
        FilledButton(onPressed: _busy ? null : _demander, child: const Text("Envoyer ma demande à l'école")),
        const SizedBox(height: 8),
        const Text(
          "Enseignant ou membre du personnel ? Demandez à la direction d'enregistrer votre numéro, puis reconnectez-vous.",
          style: TextStyle(fontSize: 12),
        ),
      ],
      if (_choix == _Choix.ecole) ...[
        const Text('Vous gérez une école : créez-la, vous en serez la direction.'),
        const SizedBox(height: 12),
        TextField(controller: _nom, decoration: const InputDecoration(labelText: 'Votre nom complet')),
        TextField(controller: _ecole, decoration: const InputDecoration(labelText: "Nom de l'école à créer")),
        const SizedBox(height: 20),
        FilledButton(onPressed: _busy ? null : _creerEcole, child: const Text("Créer l'école")),
      ],
    ]);
  }
}
