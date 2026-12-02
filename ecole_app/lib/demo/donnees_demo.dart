import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:image/image.dart' as img;

import '../core/evaluation.dart';
import '../core/format.dart';
import '../data/school_repository.dart';
import '../models/deliberation.dart';
import '../services/calculs.dart';
import '../services/fin_annee.dart';
import '../models/app_user.dart';
import '../models/frais.dart';
import '../models/remplacement.dart';
import '../models/scolarite.dart';
import '../services/emploi_du_temps.dart';
import '../services/remplacements.dart';

/// École fictive pour la démonstration. Toutes les données sont inventées.
const ecoleDemo = 'demo';

const _emailParent = 'parent.mbuyi@demo.cd';
const _emailKasongo = 'm.kasongo@demo.cd';

final utilisateursDemo = <Role, AppUser>{
  Role.admin: const AppUser(
      uid: 'u-direction', nom: 'Mme Nsimba (préfète)', role: Role.admin, ecoleId: ecoleDemo, email: 'direction@demo.cd'),
  Role.secretariat: const AppUser(
      uid: 'u-secretariat', nom: 'M. Kalala (économe)', role: Role.secretariat, ecoleId: ecoleDemo, email: 'econome@demo.cd'),
  Role.enseignant: const AppUser(
      uid: 'u-kasongo', nom: 'Marie KASONGO', role: Role.enseignant, ecoleId: ecoleDemo, email: _emailKasongo,
      classeIds: ['p5A']),
  Role.parent: const AppUser(
      uid: 'u-parent', nom: 'M. Mbuyi (parent)', role: Role.parent, ecoleId: ecoleDemo, email: _emailParent,
      eleveIds: ['p5A-1', 'h2S-2']),
  Role.eleve: const AppUser(
      uid: 'u-eleve', nom: 'Héritier MBUYI', role: Role.eleve, ecoleId: ecoleDemo, telephone: '+243990000222',
      eleveIds: ['h2S-2']),
};

/// Petit générateur déterministe : la démo est identique à chaque ouverture.
class _Alea {
  _Alea(this._x);
  int _x;
  double suivant() {
    _x = (_x * 1103515245 + 12345) & 0x7fffffff;
    return _x / 0x7fffffff;
  }
}

Future<void> remplirEcoleDemo(FirebaseFirestore db, {DateTime? maintenant}) async {
  final now = maintenant ?? DateTime.now();
  final e = db.collection('ecoles').doc(ecoleDemo);
  final repo = SchoolRepository(db, ecoleDemo);
  final alea = _Alea(42);

  await e.set({
    'nom': 'Complexe scolaire La Référence',
    'adresse': 'Av. de la Libération 45, Kinshasa/Lingwala',
    'telephone': '+243 81 000 0000',
    'devise': 'USD',
    'anneeScolaire': '2026-2027',
    'systeme': 'rdc',
    'indicatif': '+243',
    'plagesHoraires': plagesParDefaut,
    'samedi': false,
    'notificationRemplacement': 'sms',
    'alerteAbsence': 'sms',
    'seuilAbsences': 3,
    'proprietaire': 'u-direction',
    'enTete': "Ministère de l'Éducation\nProvince éducationnelle Kinshasa-Lukunga",
    'codeEcole': 'KIN-LUK-0457',
    'logo': base64Encode(logoDemo()),
  });
  for (final u in utilisateursDemo.values) {
    await db.collection('users').doc(u.uid).set(u.toMap());
  }

  // ---- Classes
  final classes = {
    'mat3': {'nom': '3e maternelle', 'cycle': 'maternelle', 'niveau': '3e maternelle', 'fraisScolarite': 250},
    'p5A': {'nom': '5e année A', 'cycle': 'primaire', 'niveau': '5e année', 'fraisScolarite': 300},
    'p6A': {'nom': '6e année A', 'cycle': 'primaire', 'niveau': '6e année', 'fraisScolarite': 320},
    'h2S': {
      'nom': '2e humanité Scientifique',
      'cycle': 'secondaire',
      'niveau': '2e humanité',
      'section': 'Scientifique',
      'fraisScolarite': 450
    },
  };
  for (final c in classes.entries) {
    await e.collection('classes').doc(c.key).set(c.value);
  }

  // ---- Bibliothèque numérique (liens réels vers des documents du ministère)
  const m = 'https://edu-nc.gouv.cd';
  final documents = [
    ('Règlement et calendrier scolaire 2026-2027', '$m/calendrier-scolaire', 'autre', null, '', 'u-direction',
        'Mme Nsimba (préfète)', 'Dates des périodes, examens et congés.'),
    ("Cahier d'exercices du degré terminal", '$m/documentation/cahier-dexercices-degre-terminal-du-primaire-5eme-et-6eme-annees-primaire/download',
        'exercices', 'p5A', 'Mathématiques', 'u-kasongo', 'Marie KASONGO', 'Exercices à faire pour la 3e période.'),
    ('Programme d\'éducation civique et morale', '$m/wp-content/uploads/2023/06/EDUCATION-CIVIQUE-ET-MORALE-PRIMAIRE.pdf',
        'cours', 'p5A', 'Éducation civique et morale', 'u-kasongo', 'Marie KASONGO', ''),
    ('Guide SVT – 2e humanité scientifique', '$m/wp-content/uploads/2022/09/MEPST_GUIDE_PE4_SVT.pdf',
        'manuels', 'h2S', 'Biologie', 'u-direction', 'Mme Nsimba (préfète)', ''),
  ];
  var jour = 0;
  for (final (titre, url, categorie, classe, matiere, auteur, nom, description) in documents) {
    await e.collection('bibliotheque').add({
      'titre': titre, 'url': url, 'categorie': categorie, 'classeId': classe, 'matiere': matiere,
      'description': description, 'auteurUid': auteur, 'auteurNom': nom,
      'date': Timestamp.fromDate(DateTime(2026, 11, 20 + jour++)),
    });
  }

  // ---- Communiqués
  await e.collection('communiques').add({
    'titre': 'Examens du 1er trimestre', 'classeId': null, 'auteurUid': 'u-direction', 'auteurNom': 'Mme Nsimba (préfète)',
    'message': 'Chers parents, les examens du 1er trimestre auront lieu du jeudi 10 au jeudi 17 décembre 2026. '
        'La proclamation des résultats est prévue le mardi 22 décembre. Les bulletins seront remis aux parents '
        'en ordre de paiement. Merci de veiller à la ponctualité de vos enfants.',
    'envoyes': ['p5A-1'], 'date': Timestamp.fromDate(DateTime(2026, 11, 28)),
  });
  await e.collection('communiques').add({
    'titre': 'Réunion de classe', 'classeId': 'p5A', 'auteurUid': 'u-kasongo', 'auteurNom': 'Marie KASONGO',
    'message': 'Chers parents de la 5e année A, une réunion avec la titulaire aura lieu le samedi 5 décembre à 9 h. '
        'Sujet : préparation des examens et suivi des devoirs.',
    'envoyes': <String>[], 'date': Timestamp.fromDate(DateTime(2026, 11, 26)),
  });

  // ---- Frais : catégories avec échéances, montants par classe, taux du jour
  final rubriques = rubriquesModele(2026);
  await e.update({'rubriques': [for (final r in rubriques) r.toMap()], 'tauxCdf': 2850});
  const parts = {'inscription': 0.1, 'tranche1': 0.25, 'tranche2': 0.25, 'tranche3': 0.25, 'examen': 0.15};
  for (final c in classes.entries) {
    final total = (c.value['fraisScolarite'] as int).toDouble();
    await e.collection('classes').doc(c.key).update({
      'montants': {for (final p in parts.entries) p.key: (total * p.value).roundToDouble()},
      'fraisScolarite': parts.values.fold<double>(0, (s, v) => s + (total * v).roundToDouble()),
    });
  }

  // ---- Branches (maxima par période ; l'examen vaut le double)
  const primaire = [
    ('fr', 'Français', 40), ('ca', 'Calcul', 40), ('li', 'Lingala', 20), ('sc', 'Sciences', 20),
    ('ge', 'Géographie', 10), ('hi', 'Histoire', 10), ('ec', 'Éducation civique et morale', 10),
  ];
  const humanites = [
    ('ma', 'Mathématiques', 50), ('ph', 'Physique', 40), ('ch', 'Chimie', 30), ('bi', 'Biologie', 30),
    ('fr', 'Français', 40), ('an', 'Anglais', 20),
  ];
  const maternelle = [('la', 'Langage', 10), ('gr', 'Graphisme', 10), ('am', 'Activités mathématiques', 10), ('ev', 'Éveil', 10)];
  final branches = {'mat3': maternelle, 'p5A': primaire, 'p6A': primaire, 'h2S': humanites};
  for (final c in branches.entries) {
    for (final (id, nom, max) in c.value) {
      await e.collection('matieres').doc('${c.key}-$id').set({'classeId': c.key, 'nom': nom, 'maxima': max, 'coefficient': 1});
    }
  }

  // ---- Enseignants
  const enseignants = [
    ('kas', 'KASONGO', 'Marie', '0812345601', _emailKasongo, 'Titulaire', ['p5A']),
    ('mbu', 'MBUYI', 'Paul', '0812345602', 'p.mbuyi@demo.cd', 'Titulaire', ['p6A']),
    ('tsh', 'TSHIBANDA', 'Rose', '0991234503', 'r.tshibanda@demo.cd', 'Mathématiques', ['h2S']),
    ('ilu', 'ILUNGA', 'Jean', '0991234504', 'j.ilunga@demo.cd', 'Physique', ['h2S']),
    ('luk', 'LUKUSA', 'Grâce', '0851234505', 'g.lukusa@demo.cd', 'Maternelle', ['mat3']),
  ];
  for (final (id, nom, prenom, tel, mail, spec, cls) in enseignants) {
    await e.collection('enseignants').doc(id).set(
        {'nom': nom, 'prenom': prenom, 'telephone': tel, 'email': mail, 'specialite': spec, 'classeIds': cls});
  }

  // ---- Élèves
  const noms = {
    'mat3': [('NGALULA', 'Divine', 'F'), ('KABAMBA', 'Josué', 'M'), ('MWAMBA', 'Merveille', 'F'), ('BOLAMBA', 'Christ', 'M'), ('KAPINGA', 'Exaucée', 'F')],
    'p5A': [('MBUYI', 'Grâce', 'F'), ('KABEYA', 'Jean', 'M'), ('NZUZI', 'Ruth', 'F'), ('MULUMBA', 'Patrick', 'M'), ('KAPEND', 'Sarah', 'F'), ('LUBOYA', 'David', 'M'), ('MASIKA', 'Esther', 'F')],
    'p6A': [('TSHILOMBO', 'Daniel', 'M'), ('KAZADI', 'Naomie', 'F'), ('MPIANA', 'Joël', 'M'), ('BIAYA', 'Rebecca', 'F'), ('NKULU', 'Samuel', 'M'), ('KALENGA', 'Prisca', 'F')],
    'h2S': [('ILUNGA', 'Benjamin', 'M'), ('MBUYI', 'Héritier', 'M'), ('MUJINGA', 'Sandra', 'F'), ('KANKU', 'Fiston', 'M'), ('MBOMBO', 'Gloria', 'F'), ('KAYEMBE', 'Cédric', 'M')],
  };
  var matricule = 0;
  final eleves = <String, List<String>>{};
  for (final c in noms.entries) {
    for (final (i, (nom, prenom, sexe)) in c.value.indexed) {
      final id = '${c.key}-${i + 1}';
      eleves.putIfAbsent(c.key, () => []).add(id);
      final parent = id == 'p5A-1' || id == 'h2S-2';
      await e.collection('eleves').doc(id).set({
        'matricule': 'EL2026-${(++matricule).toString().padLeft(5, '0')}',
        'nom': nom,
        'prenom': prenom,
        'sexe': sexe,
        'classeId': c.key,
        'dateNaissance': Timestamp.fromDate(DateTime(c.key == 'h2S' ? 2010 : c.key == 'mat3' ? 2021 : 2015, 1 + i, 3 + i * 3)),
        'parentNom': parent ? 'M. Mbuyi' : 'Parent de $prenom',
        'parentTelephone': '08${(1 + i % 5)}${(1234500 + matricule * 37).toString()}',
        'parentEmail': parent ? _emailParent : '',
        'actif': true,
        'dateInscription': Timestamp.fromDate(DateTime(2026, 9, 1)),
      });
    }
  }
  await e.collection('meta').doc('compteurs').set({'matricule': matricule});

  // ---- Notes du 1er trimestre (P1, P2, examen) ; cotes en maternelle
  final periodes = periodesPour(SystemeEvaluation.rdc, Cycle.primaire).where((p) => p.bloc == 1);
  final batch = db.batch();
  for (final c in ['p5A', 'p6A', 'h2S']) {
    for (final (i, el) in eleves[c]!.indexed) {
      final niveau = 0.45 + (i * 0.37 % 1) * 0.45; // entre 45 % et 90 %
      for (final (bid, _, max) in branches[c]!) {
        for (final p in periodes) {
          final sur = p.examen ? max * 2.0 : max.toDouble();
          final v = (sur * (niveau + (alea.suivant() - 0.5) * 0.2)).clamp(0, sur).roundToDouble();
          batch.set(e.collection('notes').doc(Note.docId(el, '$c-$bid', p.code)), {
            'eleveId': el, 'classeId': c, 'matiereId': '$c-$bid', 'periode': p.code, 'valeur': v, 'sur': sur,
          });
        }
      }
      for (final p in ['P1', 'P2']) {
        const echelle = echelleComportement;
        batch.set(e.collection('comportements').doc(Comportement.docId(el, p)), {
          'eleveId': el, 'classeId': c, 'periode': p,
          'application': echelle[(i + p.length) % 4], 'conduite': echelle[i % 3],
        });
      }
    }
  }
  for (final (i, el) in eleves['mat3']!.indexed) {
    for (final (j, (bid, _, _)) in maternelle.indexed) {
      for (final p in ['P1', 'P2']) {
        batch.set(e.collection('notes').doc(Note.docId(el, 'mat3-$bid', p)), {
          'eleveId': el, 'classeId': 'mat3', 'matiereId': 'mat3-$bid', 'periode': p, 'sur': 0,
          'cote': const ['A', 'A', 'ECA', 'A', 'NA'][(i + j + p.length) % 5],
        });
      }
    }
  }
  await batch.commit();

  // ---- Paiements : soldés, partiels, rien payé
  var recu = 0;
  // ---- Délibération d'exemple (2e humanité), calculée sur les notes saisies :
  // décisions proposées ; le premier repêchage est déjà tranché (note fictive).
  {
    final repo = SchoolRepository(db, ecoleDemo);
    final matieres = await repo.matieres('h2S').first;
    final notes = await repo.notesClasse('h2S').first;
    final ev = Evaluations(notes);
    final codes = [for (final p in periodesPour(SystemeEvaluation.rdc, Cycle.secondaire)) p.code];
    final decisions = <String, DecisionEleve>{};
    var premierRepechage = true;
    for (final id in eleves['h2S']!) {
      final score = scoreEleve(systeme: SystemeEvaluation.rdc, eleveId: id, matieres: matieres, codes: codes, ev: ev);
      final echecs = branchesEchouees(systeme: SystemeEvaluation.rdc, eleveId: id, matieres: matieres, codes: codes, ev: ev);
      var d = proposerDecision(Cycle.secondaire, score, [for (final m in echecs) m.id]);
      if (d == null) continue;
      if (d.decision == Decision.repechage && premierRepechage) {
        premierRepechage = false;
        final sur = {for (final m in matieres) m.id: m.maxima * 2};
        d = d.copier(notesRepechage: {for (final b in d.branches) b: (sur[b]! * 0.62).roundToDouble()});
        d = d.copier(finale: decisionApresRepechage(d, sur));
      }
      decisions[id] = d;
    }
    await repo.enregistrerDeliberation(Deliberation(classeId: 'h2S', annee: '2026-2027', decisions: decisions));
  }

  // ---- Caisse : paiements en francs congolais, dépenses, arrêté d'hier
  {
    final hier = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1));
    final auj = DateTime(now.year, now.month, now.day);
    // Un versement en francs l'avant-veille : la caisse CDF n'est pas vide.
    await e.collection('paiements').add({
      'eleveId': 'p5A-3', 'classeId': 'p5A', 'montant': 70.18, 'motif': 'Minerval — 2e tranche', 'rubriqueId': 'tranche2',
      'mode': 'Espèces', 'devise': 'CDF', 'montantVerse': 200000.0, 'taux': 2850.0,
      'date': Timestamp.fromDate(hier.subtract(const Duration(hours: 14))),
      'recuNumero': 'R2026-${(++recu).toString().padLeft(5, '0')}', 'encaissePar': 'M. Kalala',
    });
    for (final (i, (el, cdf)) in [('p6A-4', 142500.0), ('h2S-5', 285000.0)].indexed) {
      await e.collection('paiements').add({
        'eleveId': el, 'classeId': el.split('-').first, 'montant': (cdf / 2850 * 100).roundToDouble() / 100,
        'motif': 'Minerval — 2e tranche', 'rubriqueId': 'tranche2', 'mode': 'Espèces', 'devise': 'CDF',
        'montantVerse': cdf, 'taux': 2850.0, 'date': Timestamp.fromDate(auj.add(Duration(hours: 8 + i))),
        'recuNumero': 'R2026-${(++recu).toString().padLeft(5, '0')}', 'encaissePar': 'M. Kalala',
      });
    }
    final depenses = [
      (hier.add(const Duration(hours: 10)), 'Achat de craies et marqueurs', 18.0, 'USD', 'Fournitures et matériel didactique', 'Librairie Saint Paul'),
      (hier.add(const Duration(hours: 14)), "Facture d'électricité (SNEL)", 85000.0, 'CDF', 'Loyer, eau et électricité', 'SNEL'),
      (auj.add(const Duration(hours: 9)), 'Transport du préfet (inspection)', 15000.0, 'CDF', 'Transport et déplacements', ''),
      (auj.add(const Duration(hours: 11)), 'Réparation de la porte, 5e A', 25.0, 'USD', 'Entretien et réparations', 'Menuisier Mukendi'),
    ];
    for (final (date, libelle, montant, devise, categorie, benef) in depenses) {
      await e.collection('depenses').add({
        'date': Timestamp.fromDate(date), 'libelle': libelle, 'montant': montant, 'devise': devise,
        'categorie': categorie, 'mode': 'Espèces', 'beneficiaire': benef, 'reference': '', 'saisiPar': 'M. Kalala',
      });
    }
  }

  // ---- Année précédente archivée (2025-2026), pour l'écran des archives
  {
    final arch = e.collection('annees').doc('2025-2026');
    await arch.set({'annee': '2025-2026', 'eleves': eleves['p5A']!.length});
    final notes = await e.collection('notes').where('classeId', isEqualTo: 'p5A').get();
    for (final n in notes.docs) {
      final d = n.data();
      final v = (d['valeur'] as num?)?.toDouble();
      await arch.collection('notes').doc(n.id).set({...d, if (v != null) 'valeur': (v * 0.95).roundToDouble()});
    }
    await arch.collection('deliberations').doc('p5A').set({
      'annee': '2025-2026',
      'decisions': {for (final id in eleves['p5A']!) id: {'decision': 'admis'}},
    });
    await arch.collection('paiements').add({
      'eleveId': 'p5A-1', 'classeId': 'p5A', 'montant': 280.0, 'motif': 'Frais scolaires', 'mode': 'Espèces',
      'date': Timestamp.fromDate(DateTime(2025, 10, 6)), 'recuNumero': 'R2025-00031', 'encaissePar': 'M. Kalala',
    });
  }

  // ---- Messagerie et inscription par code
  {
    Future<void> msg(String eleve, String texte, String uid, String nom, bool parent, DateTime d) async {
      final conv = e.collection('conversations').doc(eleve);
      await conv.collection('messages').add(
          {'texte': texte, 'auteurUid': uid, 'auteurNom': nom, 'deParent': parent, 'date': Timestamp.fromDate(d)});
      final el = (await e.collection('eleves').doc(eleve).get()).data()!;
      await conv.set({
        'classeId': el['classeId'], 'eleveNom': '${el['nom']} ${el['prenom']}', 'dernierMessage': texte,
        'dernierAuteur': nom, 'date': Timestamp.fromDate(d), 'luParEcole': !parent, 'luParParent': parent,
      });
    }

    await msg('p5A-1', 'Bonjour Madame, Grâce a de la fièvre ce matin : elle ne viendra pas aujourd\'hui.',
        'u-parent', 'M. Mbuyi (parent)', true, DateTime(2026, 11, 27, 7, 10));
    await msg('p5A-1', 'Bien reçu, merci de nous prévenir. Prompt rétablissement à Grâce ; je lui garde les exercices.',
        'u-kasongo', 'Marie KASONGO', false, DateTime(2026, 11, 27, 9, 2));
    await msg('h2S-4', 'Bonjour, pouvez-vous me dire quand auront lieu les examens du 1er semestre ?',
        'u-parent-h2S-4', 'Mme Kanku', true, DateTime(2026, 11, 29, 18, 40));

    const code = 'KZ7M-4PQA';
    await e.update({'codeInscription': code});
    await db.collection('codesInscription').doc(code).set({'ecoleId': ecoleDemo, 'nomEcole': 'Complexe scolaire La Référence'});
    final p6 = (await e.collection('eleves').doc('p6A-2').get()).data()!;
    await db.collection('demandesAcces').doc('demo-demande').set({
      'code': code, 'ecoleId': ecoleDemo, 'nomEcole': 'Complexe scolaire La Référence', 'nom': 'M. Kazadi',
      'identifiant': p6['parentTelephone'] == null || (p6['parentTelephone'] as String).isEmpty
          ? '+243899000111'
          : '+243${(p6['parentTelephone'] as String).replaceAll(RegExp(r'\D'), '').replaceFirst(RegExp(r'^(243|0)'), '')}',
      'matricule': p6['matricule'], 'enfant': '${p6['prenom']} ${p6['nom']}', 'statut': 'attente',
      'date': Timestamp.fromDate(DateTime(2026, 11, 29, 20, 15)),
    });
  }

  final modes = ['Espèces', 'M-Pesa', 'Airtel Money', 'Orange Money'];
  for (final c in classes.entries) {
    final frais = (c.value['fraisScolarite'] as int).toDouble();
    for (final (i, el) in eleves[c.key]!.indexed) {
      final part = const [1.0, 0.66, 0.33, 1.0, 0.0, 0.5, 0.66][i % 7];
      final tranches = part == 0 ? 0 : (part * 3).round();
      for (var t = 0; t < tranches; t++) {
        final date = DateTime(2026, 9 + t, 5 + i);
        await e.collection('paiements').add({
          'eleveId': el, 'classeId': c.key, 'montant': (frais / 3).roundToDouble(),
          'motif': 'Minerval — ${t + 1}${t == 0 ? 're' : 'e'} tranche', 'mode': modes[(i + t) % 4],
          'date': Timestamp.fromDate(date.isAfter(now) ? now : date),
          'recuNumero': 'R2026-${(++recu).toString().padLeft(5, '0')}', 'encaissePar': 'M. Kalala',
          if (modes[(i + t) % 4] != 'Espèces')
            'reference': '${const {'M-Pesa': 'PP', 'Airtel Money': 'CI', 'Orange Money': 'OM'}[modes[(i + t) % 4]]}'
                '${DateFormat('yyMMdd').format(date)}.${(1000 + recu * 37 % 9000)}',
        });
      }
    }
  }
  await e.collection('meta').doc('compteurs').set({'recu': recu}, SetOptions(merge: true));
  await e.collection('rappels').add({
    'eleveId': 'p5A-5', 'canal': 'whatsapp', 'mode': 'manuel', 'telephone': '+243812345678', 'montant': 300.0,
    'statut': 'ouvert', 'par': 'M. Kalala', 'date': Timestamp.fromDate(now.subtract(const Duration(days: 3))),
  });

  // ---- Emplois du temps
  final profs = {'mat3': ['luk'], 'p5A': ['kas'], 'p6A': ['mbu'], 'h2S': ['tsh', 'ilu']};
  for (final c in branches.keys) {
    final bs = branches[c]!;
    var k = 0;
    for (final jour in [1, 2, 3, 4, 5]) {
      for (final (pi, plage) in plagesParDefaut.indexed) {
        if (c == 'mat3' && pi >= 4) continue; // la maternelle finit plus tôt
        if (c == 'p6A' && pi == 2) continue; // une heure libre
        final (bid, _, _) = bs[(k++ + jour) % bs.length];
        String prof;
        if (c == 'h2S') {
          prof = (bid == 'ma' || bid == 'an' || bid == 'bi') ? 'tsh' : 'ilu';
        } else {
          prof = profs[c]!.first;
        }
        final ens = enseignants.firstWhere((x) => x.$1 == prof);
        await e.collection('creneaux').doc('${c}_${jour}_${plage.replaceAll(':', '')}').set({
          'classeId': c, 'jour': jour, 'plage': plage, 'matiereId': '$c-$bid',
          'enseignantId': prof, 'enseignantNom': '${ens.$3} ${ens.$2}', 'salle': c == 'h2S' && bid == 'ch' ? 'Labo' : '',
        });
      }
    }
  }

  // ---- Appel du jour (si jour de cours)
  if (now.weekday <= 5) {
    await repo.enregistrerPresences(
      FeuillePresence(classeId: 'p5A', date: now, statuts: {
        for (final (i, el) in eleves['p5A']!.indexed)
          el: i == 3 ? StatutPresence.absent : i == 5 ? StatutPresence.retard : StatutPresence.present,
      }),
      'Marie KASONGO',
    );
  }

  // ---- Historique d'absences d'élèves (30 derniers jours de cours)
  final joursPasses = <DateTime>[];
  for (var d = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1)); joursPasses.length < 20;
      d = d.subtract(const Duration(days: 1))) {
    if (d.weekday <= 5) joursPasses.add(d);
  }
  Future<void> absenceEleve(String eleve, String classe, int ilYA,
      {bool justifiee = false, String motif = '', Map<String, dynamic>? parent, String statut = 'absent'}) async {
    final d = joursPasses[ilYA];
    await e.collection('absences').doc('${FeuillePresence.docId(classe, d)}_$eleve').set({
      'eleveId': eleve, 'classeId': classe, 'date': Timestamp.fromDate(d), 'jour': isoDay(d), 'statut': statut,
      if (justifiee) ...{'justifiee': true, 'motif': motif, 'justifiePar': 'M. Kalala'},
      if (parent != null) 'justificationParent': parent,
      if (statut == 'absent') 'alerte': {'statut': 'envoye', 'canal': 'sms'},
    });
  }
  // Deux élèves à suivre (absences répétées non justifiées).
  for (final j in [1, 4, 6, 11]) {
    await absenceEleve('p6A-3', 'p6A', j);
  }
  for (final j in [2, 3, 9]) {
    await absenceEleve('h2S-4', 'h2S', j);
  }
  // Absences justifiées, retards, justification de parent en attente.
  await absenceEleve('p5A-2', 'p5A', 5, justifiee: true, motif: 'Maladie');
  await absenceEleve('p5A-2', 'p5A', 6, justifiee: true, motif: 'Maladie');
  await absenceEleve('p6A-1', 'p6A', 2, statut: 'retard');
  await absenceEleve('p5A-6', 'p5A', 3, statut: 'retard');
  await absenceEleve('h2S-2', 'h2S', 2, parent: {'motif': 'Rendez-vous médical', 'message': 'Consultation à la clinique Ngaliema.'});
  await absenceEleve('p5A-1', 'p5A', 7); // le parent de démo peut la justifier lui-même

  // ---- Absence d'un enseignant le prochain jour de cours, avec remplacements
  var jourAbsence = DateTime(now.year, now.month, now.day);
  while (jourAbsence.weekday > 5) {
    jourAbsence = jourAbsence.add(const Duration(days: 1));
  }
  final creneaux = await repo.creneaux().first;
  final absence = AbsenceEnseignant(
    id: 'abs-ilunga',
    enseignantId: 'ilu',
    enseignantNom: 'Jean ILUNGA',
    debut: isoDay(jourAbsence),
    fin: isoDay(jourAbsence),
    motif: 'Formation',
    justifiee: true,
    note: 'Séminaire de physique au bureau de la sous-division',
  );
  await repo.declarerAbsence(absence, (id) => coursTouches(absence: absence, creneaux: creneaux, jours: [1, 2, 3, 4, 5]));
  final touches = await repo.remplacementsDuJour(isoDay(jourAbsence)).first;
  if (touches.isNotEmpty) {
    await e.collection('remplacements').doc(touches.first.id).update({
      'statut': 'remplace', 'remplacantId': 'tsh', 'remplacantNom': 'Rose TSHIBANDA',
      'notification': {'statut': 'envoye', 'canal': 'sms', 'enseignantId': 'tsh'},
    });
  }
  if (touches.length > 1) {
    await e.collection('remplacements').doc(touches[1].id).update({'statut': 'etude'});
  }
}

/// Écusson fictif pour la démonstration : cercle bleu, livre ouvert, initiales.
List<int> logoDemo() {
  final im = img.Image(width: 200, height: 200, numChannels: 4);
  final bleu = img.ColorRgba8(30, 90, 168, 255);
  final or = img.ColorRgba8(232, 180, 40, 255);
  final blanc = img.ColorRgba8(255, 255, 255, 255);
  img.fillCircle(im, x: 100, y: 100, radius: 96, color: or);
  img.fillCircle(im, x: 100, y: 100, radius: 88, color: bleu);
  // Livre ouvert
  img.fillRect(im, x1: 52, y1: 58, x2: 98, y2: 112, color: blanc);
  img.fillRect(im, x1: 102, y1: 58, x2: 148, y2: 112, color: blanc);
  for (var y = 68; y <= 102; y += 9) {
    img.drawLine(im, x1: 58, y1: y, x2: 92, y2: y, color: bleu);
    img.drawLine(im, x1: 108, y1: y, x2: 142, y2: y, color: bleu);
  }
  img.drawString(im, 'LR', font: img.arial48, x: 72, y: 120, color: or);
  return img.encodePng(im);
}
