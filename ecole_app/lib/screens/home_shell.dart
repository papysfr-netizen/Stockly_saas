import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_user.dart';
import '../providers/providers.dart';
import 'classes/classes_screen.dart';
import 'dashboard/dashboard_screen.dart';
import 'eleves/eleve_detail_screen.dart';
import 'eleves/eleves_screen.dart';
import 'emploi_du_temps/emploi_du_temps_screen.dart';
import 'enseignants/enseignants_screen.dart';
import 'fin_annee/fin_annee_screen.dart';
import 'indicateurs/indicateurs_screen.dart';
import 'remplacements/remplacements_screen.dart';
import 'bibliotheque/bibliotheque_screen.dart';
import 'caisse/caisse_screen.dart';
import 'calendrier/calendrier_screen.dart';
import 'communiques/communiques_screen.dart';
import 'messages/messages_screen.dart';
import 'notes/notes_screen.dart';
import 'paiements/paiements_screen.dart';
import 'parents/parent_screen.dart';
import 'presences/presences_screen.dart';
import 'settings/settings_screen.dart';
import 'suivi/suivi_absences_screen.dart';

class _Section {
  const _Section(this.titre, this.icon, this.page, {this.badge = 0});
  final int badge;
  final String titre;
  final IconData icon;
  final Widget page;
}

List<_Section> _sectionsPour(AppUser u, {int nonLus = 0}) => [
      if (u.canManageEleves) const _Section('Tableau de bord', Icons.dashboard_outlined, DashboardScreen()),
      if (u.role == Role.parent) const _Section('Mes enfants', Icons.family_restroom, ParentScreen()),
      if (u.role == Role.eleve) const _Section('Mon espace', Icons.school_outlined, MonEspaceScreen()),
      if (u.isStaff) const _Section('Élèves', Icons.groups_outlined, ElevesScreen()),
      if (u.isStaff) const _Section('Classes', Icons.class_outlined, ClassesScreen()),
      if (u.canManagePaiements) const _Section('Frais de scolarité', Icons.payments_outlined, PaiementsScreen()),
      if (u.canManagePaiements) const _Section('Caisse et dépenses', Icons.point_of_sale, CaisseScreen()),
      if (u.canSaisirNotes) const _Section('Notes & bulletins', Icons.grading, NotesScreen()),
      if (u.isStaff)
        const _Section('Emploi du temps', Icons.calendar_view_week_outlined, EmploiDuTempsScreen()),
      if (u.canManageEleves) const _Section('Absences & remplacements', Icons.swap_horiz, RemplacementsScreen()),
      if (u.canFairePresences) const _Section('Présences', Icons.fact_check_outlined, PresencesScreen()),
      if (u.canManageEleves) const _Section('Suivi des absences', Icons.person_search_outlined, SuiviAbsencesScreen()),
      if (u.isAdmin) const _Section('Indicateurs', Icons.insights_outlined, IndicateursScreen()),
      if (u.isAdmin) const _Section("Fin d'année", Icons.workspace_premium_outlined, FinAnneeScreen()),
      if (u.isAdmin) const _Section('Enseignants', Icons.co_present_outlined, EnseignantsScreen()),
      if (u.role != Role.eleve) _Section('Messages', Icons.forum_outlined, const MessagesScreen(), badge: nonLus),
      const _Section('Communiqués', Icons.campaign_outlined, CommuniquesScreen()),
      const _Section('Calendrier scolaire', Icons.event_note, CalendrierScreen()),
      const _Section('Bibliothèque', Icons.local_library_outlined, BibliothequeScreen()),
      const _Section('Paramètres', Icons.settings_outlined, SettingsScreen()),
    ];

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});
  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider);
    final ecole = ref.watch(ecoleProvider).valueOrNull;
    final sections = _sectionsPour(me, nonLus: ref.watch(nonLusProvider));
    final index = _index.clamp(0, sections.length - 1);
    final large = MediaQuery.sizeOf(context).width >= 900;

    final menu = NavigationDrawer(
      selectedIndex: index,
      onDestinationSelected: (i) {
        setState(() => _index = i);
        if (!large) Navigator.pop(context);
      },
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 16, 4),
          child: Row(children: [
            if (ecole?.logoOctets != null) ...[
              Container(
                width: 40,
                height: 40,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
                child: Image.memory(ecole!.logoOctets!, fit: BoxFit.contain, gaplessPlayback: true),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(child: Text(ecole?.nom ?? '', style: Theme.of(context).textTheme.titleMedium)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 0, 16, 12),
          child: Text('${me.nom} · ${me.role.label}', style: Theme.of(context).textTheme.bodySmall),
        ),
        for (final s in sections)
          NavigationDrawerDestination(
            icon: s.badge > 0 ? Badge(label: Text('${s.badge}'), child: Icon(s.icon)) : Icon(s.icon),
            label: Text(s.titre),
          ),
      ],
    );

    final horsLigne = ref.watch(enLigneProvider).valueOrNull == false;
    final contenu = Column(children: [
      if (horsLigne) const BandeauHorsLigne(),
      Expanded(child: sections[index].page),
    ]);
    return Scaffold(
      appBar: AppBar(title: Text(sections[index].titre)),
      drawer: large ? null : menu,
      body: large
          ? Row(children: [
              SizedBox(width: 280, child: menu),
              const VerticalDivider(width: 1),
              Expanded(child: contenu),
            ])
          : contenu,
    );
  }
}

/// Affiché quand l'appareil n'a plus de réseau.
class BandeauHorsLigne extends StatelessWidget {
  const BandeauHorsLigne({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          Icon(Icons.cloud_off, size: 18, color: scheme.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Hors connexion : vous pouvez continuer. Les saisies seront envoyées au retour du réseau.',
              style: TextStyle(color: scheme.onTertiaryContainer, fontSize: 13),
            ),
          ),
        ]),
      ),
    );
  }
}
