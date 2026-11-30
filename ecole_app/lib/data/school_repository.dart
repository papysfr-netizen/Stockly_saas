import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/format.dart';
import '../core/hors_ligne.dart';
import '../services/fin_annee.dart';
import '../core/programme_rdc.dart';
import '../models/absence_eleve.dart';
import '../models/app_user.dart';
import '../models/classe.dart';
import '../models/communique.dart';
import '../models/deliberation.dart';
import '../models/demande_acces.dart';
import '../models/depense.dart';
import '../models/document_ecole.dart';
import '../models/frais.dart';
import '../models/message.dart';
import '../models/ecole.dart';
import '../models/emploi_du_temps.dart';
import '../models/remplacement.dart';
import '../models/eleve.dart';
import '../models/scolarite.dart';
import '../services/import_excel.dart';

/// Accès aux données d'une école : `ecoles/{ecoleId}/...`
class SchoolRepository {
  SchoolRepository(this._db, this.ecoleId);
  final FirebaseFirestore _db;
  final String ecoleId;

  DocumentReference<Map<String, dynamic>> get _ecole => _db.collection('ecoles').doc(ecoleId);
  CollectionReference<Map<String, dynamic>> _col(String name) => _ecole.collection(name);

  // ---------------- École ----------------
  Stream<Ecole> ecole() => _ecole.snapshots().map(Ecole.fromDoc);
  /// Le logo n'est jamais écrit ici (voir [majLogo]) : un enregistrement des
  /// informations ne doit pas écraser un logo changé entre-temps.
  Future<void> majEcole(Ecole e) => _ecole.set(e.toMap()..remove('logo'), SetOptions(merge: true));

  /// Rubriques de frais et taux du jour (francs congolais pour 1 dollar).
  Future<void> majFrais({List<Rubrique>? rubriques, double? tauxCdf}) => _ecole.update({
        if (rubriques != null) 'rubriques': [for (final r in rubriques) r.toMap()],
        if (tauxCdf != null) 'tauxCdf': tauxCdf,
        if (tauxCdf != null) 'tauxDate': FieldValue.serverTimestamp(),
      });

  /// Remplace (ou retire, avec une chaîne vide) le logo de l'école, seul.
  Future<void> majLogo(String base64) => _ecole.update({'logo': base64});

  // ---------------- Classes & matières ----------------
  Stream<List<Classe>> classes() =>
      _col('classes').orderBy('nom').snapshots().map((s) => s.docs.map(Classe.fromDoc).toList());

  Future<void> enregistrerClasse(Classe c) => c.id.isEmpty
      ? _col('classes').add(c.toMap())
      : _col('classes').doc(c.id).set(c.toMap(), SetOptions(merge: true));

  Future<void> supprimerClasse(String id) => _col('classes').doc(id).delete();

  Stream<List<Matiere>> matieres(String classeId) => _col('matieres')
      .where('classeId', isEqualTo: classeId)
      .snapshots()
      .map((s) => s.docs.map(Matiere.fromDoc).toList()..sort((a, b) => a.nom.compareTo(b.nom)));

  Future<void> enregistrerMatiere(Matiere m) => m.id.isEmpty
      ? _col('matieres').add(m.toMap())
      : _col('matieres').doc(m.id).set(m.toMap(), SetOptions(merge: true));

  /// Toutes les branches de l'école.
  Future<List<Matiere>> toutesMatieres() async =>
      (await _col('matieres').get()).docs.map(Matiere.fromDoc).toList();

  /// Noms de toutes les branches de l'école (id → nom).
  Stream<Map<String, String>> nomsMatieres() => _col('matieres')
      .snapshots()
      .map((s) => {for (final d in s.docs) d.id: (d.data()['nom'] ?? '') as String});

  Future<void> supprimerMatiere(String id) => _col('matieres').doc(id).delete();

  /// Vrai quand les données viennent du serveur, faux quand l'appareil
  /// travaille sur sa copie locale (pas de réseau).
  Stream<bool> enLigne() =>
      _ecole.snapshots(includeMetadataChanges: true).map((s) => !s.metadata.isFromCache);

  // ---------- Fin d'année ----------
  Stream<Map<String, Deliberation>> deliberations() => _col('deliberations')
      .snapshots()
      .map((s) => {for (final d in s.docs) d.id: Deliberation.fromDoc(d)});

  Future<void> enregistrerDeliberation(Deliberation d) => _col('deliberations')
      .doc(d.classeId)
      .set({...d.toMap(), 'date': FieldValue.serverTimestamp()});

  /// Collections de l'année archivées à la clôture (sous annees/{annee}/…).
  static const collectionsAnnuelles = [
    'notes', 'comportements', 'presences', 'absences', 'paiements', 'rappels', 'deliberations', 'depenses', 'arretes',
  ];

  /// Clôture l'année : passage des élèves, report des arriérés, archivage
  /// des données de l'année, nouvelle année scolaire.
  /// Peut être relancée après une coupure : un élève déjà traité
  /// (anneePassage = [annee]) n'est pas déplacé une seconde fois, et
  /// l'archivage reprend où il s'était arrêté.
  Future<void> cloturerAnnee({
    required String annee,
    required String nouvelleAnnee,
    required List<Mouvement> mouvements,
    required Map<String, double> arrieres,
    void Function(String etape)? progression,
  }) async {
    // 1. Élèves : classe, sortie, arriéré.
    progression?.call('Passage des élèves…');
    final dejaFaits = {
      for (final d in (await _col('eleves').where('anneePassage', isEqualTo: annee).get()).docs) d.id,
    };
    final aFaire = mouvements.where((m) => !dejaFaits.contains(m.eleve.id)).toList();
    for (var i = 0; i < aFaire.length; i += 400) {
      final b = _db.batch();
      for (final m in aFaire.skip(i).take(400)) {
        b.update(_col('eleves').doc(m.eleve.id), {
          'anneePassage': annee,
          'arriere': arrieres[m.eleve.id] ?? 0,
          ...switch (m) {
            Passe(:final vers) => {'classeId': vers, 'redoublant': false},
            Redouble() => {'redoublant': true},
            Sort(:final motif) => {'actif': false, 'sortie': motif},
          },
        });
      }
      await b.commit();
    }

    // 2. Archivage des données de l'année.
    for (final col in collectionsAnnuelles) {
      progression?.call('Archivage : $col…');
      while (true) {
        final docs = (await _col(col).limit(200).get()).docs;
        if (docs.isEmpty) break;
        final b = _db.batch();
        for (final d in docs) {
          b.set(_ecole.collection('annees').doc(annee).collection(col).doc(d.id), d.data());
          b.delete(d.reference);
        }
        await b.commit();
      }
    }

    // 3. Nouvelle année.
    progression?.call('Nouvelle année scolaire…');
    await _ecole.collection('annees').doc(annee).set({
      'annee': annee,
      'cloturee': FieldValue.serverTimestamp(),
      'eleves': mouvements.length,
    });
    await _ecole.update({'anneeScolaire': nouvelleAnnee});
  }

  // ---------- Messagerie parents ↔ école ----------
  /// Conversations visibles : toutes (direction, secrétariat), celles des
  /// classes d'un enseignant, celles des enfants d'un parent.
  Stream<List<Conversation>> conversations({List<String>? classeIds}) {
    Query<Map<String, dynamic>> q = _col('conversations');
    if (classeIds != null) {
      if (classeIds.isEmpty) return Stream.value(const []);
      q = q.where('classeId', whereIn: classeIds.take(30).toList());
    }
    return q.snapshots().map((s) => s.docs.map(Conversation.fromDoc).toList()
      ..sort((a, b) => (b.date ?? DateTime(9999)).compareTo(a.date ?? DateTime(9999))));
  }

  /// Conversation d'un élève (nulle tant qu'aucun message n'a été écrit).
  Stream<Conversation?> conversation(String eleveId) =>
      _col('conversations').doc(eleveId).snapshots().map((d) => d.exists ? Conversation.fromDoc(d) : null);

  Stream<List<Message>> messages(String eleveId) => _col('conversations')
      .doc(eleveId)
      .collection('messages')
      .orderBy('date')
      .limitToLast(200)
      .snapshots()
      .map((s) => s.docs.map(Message.fromDoc).toList());

  /// Envoie un message et met à jour la conversation (aperçu, non lu).
  Future<void> envoyerMessage({
    required String eleveId,
    required String classeId,
    required String eleveNom,
    required String texte,
    required String auteurUid,
    required String auteurNom,
    required bool deParent,
  }) {
    final conv = _col('conversations').doc(eleveId);
    final b = _db.batch()
      ..set(conv.collection('messages').doc(), {
        'texte': texte.trim(),
        'auteurUid': auteurUid,
        'auteurNom': auteurNom,
        'deParent': deParent,
        'date': FieldValue.serverTimestamp(),
      })
      ..set(
          conv,
          {
            'classeId': classeId,
            'eleveNom': eleveNom,
            'dernierMessage': apercu(texte),
            'dernierAuteur': auteurNom,
            'date': FieldValue.serverTimestamp(),
            'luParEcole': !deParent,
            'luParParent': deParent,
          },
          SetOptions(merge: true));
    return ecrireOuMettreEnAttente(b.commit());
  }

  Future<void> marquerLu(String eleveId, {required bool parent}) => ecrireOuMettreEnAttente(_col('conversations')
      .doc(eleveId)
      .set({parent ? 'luParParent' : 'luParEcole': true}, SetOptions(merge: true)));

  // ---------- Archives des années clôturées ----------
  /// Années archivées, la plus récente d'abord.
  Future<List<String>> anneesArchivees() async {
    final docs = (await _ecole.collection('annees').get()).docs.map((d) => d.id).toList();
    return docs..sort((a, b) => b.compareTo(a));
  }

  CollectionReference<Map<String, dynamic>> _archive(String annee, String col) =>
      _ecole.collection('annees').doc(annee).collection(col);

  /// Contenu archivé d'une classe pour une année.
  Future<({List<Note> notes, List<Comportement> comportements, Deliberation? deliberation})> archiveClasse(
      String annee, String classeId) async {
    final notes = (await _archive(annee, 'notes').where('classeId', isEqualTo: classeId).get())
        .docs.map(Note.fromDoc).toList();
    final comps = (await _archive(annee, 'comportements').where('classeId', isEqualTo: classeId).get())
        .docs.map(Comportement.fromDoc).toList();
    final d = await _archive(annee, 'deliberations').doc(classeId).get();
    return (notes: notes, comportements: comps, deliberation: d.exists ? Deliberation.fromDoc(d) : null);
  }

  Future<List<AbsenceEleve>> archiveAbsences(String annee, String eleveId) async =>
      (await _archive(annee, 'absences').where('eleveId', isEqualTo: eleveId).get())
          .docs.map(AbsenceEleve.fromDoc).toList();

  Future<List<Paiement>> archivePaiements(String annee, {String? eleveId}) async {
    Query<Map<String, dynamic>> q = _archive(annee, 'paiements');
    if (eleveId != null) q = q.where('eleveId', isEqualTo: eleveId);
    return (await q.get()).docs.map(Paiement.fromDoc).toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  /// Élèves par identifiant, y compris ceux qui ont quitté l'école.
  Future<List<Eleve>> elevesParIds(Iterable<String> ids) async {
    final r = <Eleve>[];
    for (final id in ids.toSet()) {
      final d = await _col('eleves').doc(id).get();
      if (d.exists) r.add(Eleve.fromDoc(d));
    }
    return r..sort((a, b) => a.nomComplet.compareTo(b.nomComplet));
  }

  // ---------- Communiqués ----------
  Stream<List<Communique>> communiques() => _col('communiques').snapshots().map((s) =>
      s.docs.map(Communique.fromDoc).toList()
        ..sort((a, b) => (b.date ?? DateTime(9999)).compareTo(a.date ?? DateTime(9999))));

  Future<void> enregistrerCommunique(Communique c) => c.id.isEmpty
      ? _col('communiques').add({...c.toMap(), 'envoyes': <String>[], 'date': FieldValue.serverTimestamp()})
      : _col('communiques').doc(c.id).update(c.toMap());

  /// Note que le communiqué est parti vers le parent de ces élèves.
  Future<void> noterCommuniqueEnvoye(String id, List<String> eleveIds) =>
      _col('communiques').doc(id).update({'envoyes': FieldValue.arrayUnion(eleveIds)});

  Future<void> supprimerCommunique(String id) => _col('communiques').doc(id).delete();

  // ---------- Bibliothèque numérique ----------
  Stream<List<DocumentEcole>> documents() => _col('bibliotheque').snapshots().map((s) =>
      s.docs.map(DocumentEcole.fromDoc).toList()
        ..sort((a, b) => (b.date ?? DateTime(9999)).compareTo(a.date ?? DateTime(9999))));

  Future<void> enregistrerDocument(DocumentEcole d) => d.id.isEmpty
      ? _col('bibliotheque').add({...d.toMap(), 'date': FieldValue.serverTimestamp()})
      : _col('bibliotheque').doc(d.id).update(d.toMap());

  Future<void> supprimerDocument(String id) => _col('bibliotheque').doc(id).delete();

  /// Ajoute à la classe les branches du modèle qui n'y sont pas encore
  /// (comparaison sans casse ni accents). Retourne le nombre ajouté.
  Future<int> ajouterBranchesModele(String classeId, List<BrancheModele> modele) async {
    final existantes = (await _col('matieres').where('classeId', isEqualTo: classeId).get())
        .docs
        .map((d) => cleBranche((d.data()['nom'] ?? '') as String))
        .toSet();
    final aAjouter = [
      for (final b in modele)
        if (existantes.add(cleBranche(b.nom))) b,
    ];
    if (aAjouter.isEmpty) return 0;
    final batch = _db.batch();
    for (final b in aAjouter) {
      batch.set(
          _col('matieres').doc(),
          Matiere(id: '', classeId: classeId, nom: b.nom, maxima: b.maxima == 0 ? 10 : b.maxima)
              .toMap());
    }
    await batch.commit();
    return aAjouter.length;
  }

  // ---------------- Élèves ----------------
  Stream<List<Eleve>> eleves({String? classeId}) {
    Query<Map<String, dynamic>> q = _col('eleves').where('actif', isEqualTo: true);
    if (classeId != null) q = q.where('classeId', isEqualTo: classeId);
    return q.snapshots().map((s) => s.docs.map(Eleve.fromDoc).toList()
      ..sort((a, b) => a.nomComplet.compareTo(b.nomComplet)));
  }

  Stream<Eleve?> eleve(String id) =>
      _col('eleves').doc(id).snapshots().map((d) => d.exists ? Eleve.fromDoc(d) : null);

  Future<String> enregistrerEleve(Eleve e) async {
    if (e.id.isNotEmpty) {
      await ecrireOuMettreEnAttente(_col('eleves').doc(e.id).set(e.toMap(), SetOptions(merge: true)));
      return e.id;
    }
    final ref = _col('eleves').doc();
    final matricule = e.matricule.isNotEmpty ? e.matricule : await _numeroOuProvisoire('matricule', 'EL', ref.id);
    await ecrireOuMettreEnAttente(ref.set(Eleve(
      id: ref.id,
      matricule: matricule,
      nom: e.nom,
      prenom: e.prenom,
      classeId: e.classeId,
      dateNaissance: e.dateNaissance,
      sexe: e.sexe,
      parentNom: e.parentNom,
      parentTelephone: e.parentTelephone,
      parentEmail: e.parentEmail,
    ).toMap()));
    return ref.id;
  }

  /// Retire l'élève des listes sans effacer son historique.
  Future<void> archiverEleve(String id) => _col('eleves').doc(id).update({'actif': false});

  /// Donne au parent l'accès à la fiche de l'élève, pour chacun de ses
  /// identifiants (e-mail en minuscules, téléphone en E.164) : met à jour son
  /// compte s'il existe déjà, sinon crée/complète une invitation.
  Future<void> lierParent({
    required List<String> identifiants,
    required String nom,
    required String eleveId,
  }) async {
    for (final id in identifiants.where((i) => i.isNotEmpty)) {
      await _lierParentEleves(id, nom, [eleveId]);
    }
  }

  Future<void> _lierParentEleves(String identifiant, String nom, List<String> eleveIds) async {
    final compte = await _compte(identifiant);
    if (compte != null) {
      await compte.update({'eleveIds': FieldValue.arrayUnion(eleveIds)});
      return;
    }
    await _db.collection('invitations').doc(identifiant).set({
      'identifiant': identifiant,
      'nom': nom,
      'role': Role.parent.name,
      'ecoleId': ecoleId,
      'eleveIds': FieldValue.arrayUnion(eleveIds),
      'creeLe': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ---------------- Caisse et dépenses ----------------
  Stream<List<Depense>> depenses() => _col('depenses')
      .snapshots()
      .map((s) => s.docs.map(Depense.fromDoc).toList()..sort((a, b) => b.date.compareTo(a.date)));

  Future<void> enregistrerDepense(Depense d) => ecrireOuMettreEnAttente(
      d.id.isEmpty ? _col('depenses').add(d.toMap()) : _col('depenses').doc(d.id).set(d.toMap()));

  Future<void> supprimerDepense(String id) => _col('depenses').doc(id).delete();

  Stream<List<ArreteCaisse>> arretes() =>
      _col('arretes').snapshots().map((s) => s.docs.map(ArreteCaisse.fromDoc).toList());

  Future<void> arreterCaisse(ArreteCaisse a) =>
      _col('arretes').doc(a.jour).set({...a.toMap(), 'date': FieldValue.serverTimestamp()});

  // ---------------- Inscription des parents par code ----------------
  /// Crée (ou remplace) le code d'inscription des parents ; l'ancien code
  /// cesse de fonctionner. Retourne le nouveau code.
  Future<String> activerCodeInscription({required String nomEcole, String ancien = ''}) async {
    final code = genererCodeInscription();
    final b = _db.batch()
      ..set(_db.collection('codesInscription').doc(code), {
        'ecoleId': ecoleId,
        'nomEcole': nomEcole,
        'creeLe': FieldValue.serverTimestamp(),
      })
      ..update(_ecole, {'codeInscription': code});
    if (ancien.isNotEmpty) b.delete(_db.collection('codesInscription').doc(ancien));
    await b.commit();
    return code;
  }

  Future<void> desactiverCodeInscription(String code) => (_db.batch()
        ..delete(_db.collection('codesInscription').doc(code))
        ..update(_ecole, {'codeInscription': ''}))
      .commit();

  /// Demandes d'accès des parents adressées à l'école.
  Stream<List<DemandeAcces>> demandesAcces() => _db
      .collection('demandesAcces')
      .where('ecoleId', isEqualTo: ecoleId)
      .snapshots()
      .map((s) => s.docs.map(DemandeAcces.fromDoc).toList()
        ..sort((a, b) => (a.date ?? DateTime(0)).compareTo(b.date ?? DateTime(0))));

  /// Accepte : le compte du parent est rattaché à l'élève (invitation créée,
  /// le parent entre dans l'application), et la demande est supprimée.
  Future<void> accepterDemande(DemandeAcces d, String eleveId) async {
    await lierParent(identifiants: [d.identifiant], nom: d.nom, eleveId: eleveId);
    await _db.collection('demandesAcces').doc(d.uid).delete();
  }

  Future<void> refuserDemande(String uid, String motif) =>
      _db.collection('demandesAcces').doc(uid).update({'statut': 'refusee', 'motif': motif});

  /// Invite l'élève lui-même (son numéro ou son e-mail) : il verra ses
  /// notes, absences et emploi du temps. Refusé si l'identifiant est déjà
  /// celui d'un compte ou d'une invitation de l'école (souvent le parent).
  Future<void> inviterEleve({required String identifiant, required String nom, required String eleveId}) async {
    if (await _compte(identifiant) != null) {
      throw StateError('Ce numéro ou cet e-mail est déjà utilisé par un compte de l\'école (le parent ?).');
    }
    final inv = await _db.collection('invitations').doc(identifiant).get();
    if (inv.exists && inv.data()?['role'] != Role.eleve.name) {
      throw StateError('Une invitation existe déjà pour ce numéro ou cet e-mail (parent ou personnel).');
    }
    await _db.collection('invitations').doc(identifiant).set({
      'identifiant': identifiant,
      'nom': nom,
      'role': Role.eleve.name,
      'ecoleId': ecoleId,
      'eleveIds': [eleveId],
      'classeIds': <String>[],
      'creeLe': FieldValue.serverTimestamp(),
    });
  }

  // ---------------- Import Excel ----------------
  /// Écrit un import déjà vérifié ([PlanImport.importable]).
  Future<({int classes, int branches, int enseignants, int eleves, int parents})> appliquerImport(
    PlanImport plan, {
    void Function(String etape)? progression,
  }) async {
    Future<void> parLots(List<void Function(WriteBatch)> ops) async {
      for (var i = 0; i < ops.length; i += 400) {
        final b = _db.batch();
        for (final op in ops.skip(i).take(400)) {
          op(b);
        }
        await b.commit();
      }
    }

    String cle(String s) => s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

    // 1. Classes
    progression?.call('Classes…');
    final idsClasses = {for (final c in await classes().first) cle(c.nom): c.id};
    final nouvelles = <void Function(WriteBatch)>[];
    for (final c in plan.classes) {
      final ref = _col('classes').doc();
      idsClasses[cle(c.nom)] = ref.id;
      nouvelles.add((b) => b.set(ref, c.toMap()));
    }
    await parLots(nouvelles);

    // 2. Branches
    progression?.call('Branches…');
    await parLots([
      for (final (classe, m) in plan.branches)
        (b) => b.set(_col('matieres').doc(), {...m.toMap(), 'classeId': idsClasses[cle(classe)]}),
    ]);

    // 3. Enseignants (avec leurs comptes / invitations)
    for (final (i, e) in plan.enseignants.indexed) {
      progression?.call('Enseignants ${i + 1}/${plan.enseignants.length}…');
      await enregistrerEnseignant(
        Enseignant(
          id: '',
          nom: e.enseignant.nom,
          prenom: e.enseignant.prenom,
          telephone: e.enseignant.telephone,
          email: e.enseignant.email,
          specialite: e.enseignant.specialite,
          classeIds: [for (final n in e.classesNoms) idsClasses[cle(n)]!],
        ),
        identifiants: e.identifiants,
      );
    }

    // 4. Élèves (matricules réservés en une fois)
    progression?.call('Élèves…');
    final sansMatricule = plan.eleves.where((e) => e.eleve.matricule.isEmpty).length;
    final numeros = await _reserverNumeros('matricule', 'EL', sansMatricule);
    var n = 0;
    final parParent = <String, ({String nom, List<String> eleveIds})>{};
    final ecritures = <void Function(WriteBatch)>[];
    for (final ei in plan.eleves) {
      final ref = _col('eleves').doc();
      final e = ei.eleve;
      final complet = Eleve(
        id: ref.id,
        matricule: e.matricule.isNotEmpty ? e.matricule : numeros[n++],
        nom: e.nom,
        prenom: e.prenom,
        classeId: idsClasses[cle(ei.classeNom)]!,
        dateNaissance: e.dateNaissance,
        sexe: e.sexe,
        parentNom: e.parentNom,
        parentTelephone: e.parentTelephone,
        parentEmail: e.parentEmail,
      );
      ecritures.add((b) => b.set(ref, complet.toMap()));
      for (final id in ei.identifiantsParent) {
        final p = parParent[id];
        parParent[id] = (nom: p?.nom ?? e.parentNom, eleveIds: [...?p?.eleveIds, ref.id]);
      }
    }
    await parLots(ecritures);

    // 5. Parents : une invitation par numéro / e-mail, frères et sœurs regroupés
    var i = 0;
    for (final p in parParent.entries) {
      progression?.call('Parents ${++i}/${parParent.length}…');
      await _lierParentEleves(p.key, p.value.nom, p.value.eleveIds);
    }
    return (
      classes: plan.classes.length,
      branches: plan.branches.length,
      enseignants: plan.enseignants.length,
      eleves: plan.eleves.length,
      parents: parParent.length,
    );
  }

  /// Compte de l'école dont l'e-mail ou le téléphone vaut [identifiant].
  Future<DocumentReference<Map<String, dynamic>>?> _compte(String identifiant) async {
    final champ = identifiant.startsWith('+') ? 'telephone' : 'email';
    final r = await _db
        .collection('users')
        .where('ecoleId', isEqualTo: ecoleId)
        .where(champ, isEqualTo: identifiant)
        .limit(1)
        .get();
    return r.docs.isEmpty ? null : r.docs.first.reference;
  }

  // ---------------- Enseignants & comptes ----------------
  Stream<List<Enseignant>> enseignants() => _col('enseignants')
      .orderBy('nom')
      .snapshots()
      .map((s) => s.docs.map(Enseignant.fromDoc).toList());

  /// Enregistre l'enseignant et, pour son e-mail et/ou son téléphone, lui
  /// donne un compte (ou met à jour ses classes s'il en a déjà un).
  Future<void> enregistrerEnseignant(Enseignant e, {required List<String> identifiants}) async {
    final ref = e.id.isEmpty ? _col('enseignants').doc() : _col('enseignants').doc(e.id);
    await ref.set(e.toMap(), SetOptions(merge: true));
    for (final id in identifiants.where((i) => i.isNotEmpty)) {
      final compte = await _compte(id);
      if (compte != null) {
        await compte.update({'classeIds': e.classeIds});
      } else {
        await inviter(Invitation(
          identifiant: id,
          nom: e.nomComplet,
          role: Role.enseignant,
          ecoleId: ecoleId,
          classeIds: e.classeIds,
        ));
      }
    }
  }

  Future<void> supprimerEnseignant(String id) => _col('enseignants').doc(id).delete();

  Future<void> inviter(Invitation inv) =>
      _db.collection('invitations').doc(inv.identifiant).set(inv.toMap());

  Stream<List<Invitation>> invitations() => _db
      .collection('invitations')
      .where('ecoleId', isEqualTo: ecoleId)
      .snapshots()
      .map((s) => s.docs.map((d) => Invitation.fromMap(d.id, d.data())).toList());

  Future<void> annulerInvitation(String identifiant) =>
      _db.collection('invitations').doc(identifiant).delete();

  Stream<List<AppUser>> utilisateurs() => _db
      .collection('users')
      .where('ecoleId', isEqualTo: ecoleId)
      .snapshots()
      .map((s) => s.docs.map(AppUser.fromDoc).toList());

  // ---------------- Paiements ----------------
  Stream<List<Paiement>> paiements({String? eleveId}) {
    Query<Map<String, dynamic>> q = _col('paiements');
    if (eleveId != null) q = q.where('eleveId', isEqualTo: eleveId);
    return q.snapshots().map((s) =>
        s.docs.map(Paiement.fromDoc).toList()..sort((a, b) => b.date.compareTo(a.date)));
  }

  /// Enregistre un paiement et lui attribue un numéro de reçu.
  /// Sans réseau, le compteur partagé est inaccessible : le reçu reçoit un
  /// numéro tiré de l'identifiant du paiement (unique), et l'écriture part
  /// dès le retour de la connexion.
  Future<Paiement> encaisser(Paiement p) async {
    final ref = _col('paiements').doc();
    final numero = await _numeroOuProvisoire('recu', 'R', ref.id);
    final complet = Paiement(
      id: ref.id,
      eleveId: p.eleveId,
      classeId: p.classeId,
      montant: p.montant,
      motif: p.motif,
      mode: p.mode,
      reference: p.reference,
      rubriqueId: p.rubriqueId,
      devise: p.devise,
      montantVerse: p.montantVerse,
      taux: p.taux,
      date: p.date,
      recuNumero: numero,
      encaissePar: p.encaissePar,
    );
    await ecrireOuMettreEnAttente(ref.set(complet.toMap()));
    return complet;
  }

  Future<void> annulerPaiement(String id) => _col('paiements').doc(id).delete();

  // ---------------- Notes ----------------
  /// Toutes les évaluations d'une classe (toutes périodes).
  Stream<List<Note>> notesClasse(String classeId) => _col('notes')
      .where('classeId', isEqualTo: classeId)
      .snapshots()
      .map((s) => s.docs.map(Note.fromDoc).toList());

  Stream<List<Note>> notesEleve(String eleveId) => _col('notes')
      .where('eleveId', isEqualTo: eleveId)
      .snapshots()
      .map((s) => s.docs.map(Note.fromDoc).toList());

  /// Enregistre les points d'une branche pour une période ; `null` efface.
  Future<void> enregistrerNotes({
    required String classeId,
    required String matiereId,
    required String periode,
    required double sur,
    required Map<String, double?> valeurs,
  }) =>
      _ecrireNotes(matiereId, periode, valeurs.map((eleveId, v) => MapEntry(
          eleveId,
          v == null
              ? null
              : Note(id: '', eleveId: eleveId, classeId: classeId, matiereId: matiereId, periode: periode, valeur: v, sur: sur))));

  /// Enregistre les cotes (maternelle) d'une branche pour une période.
  Future<void> enregistrerCotes({
    required String classeId,
    required String matiereId,
    required String periode,
    required Map<String, String?> cotes,
  }) =>
      _ecrireNotes(matiereId, periode, cotes.map((eleveId, c) => MapEntry(
          eleveId,
          c == null
              ? null
              : Note(id: '', eleveId: eleveId, classeId: classeId, matiereId: matiereId, periode: periode, cote: c, sur: 0))));

  Future<void> _ecrireNotes(String matiereId, String periode, Map<String, Note?> notes) async {
    final batch = _db.batch();
    notes.forEach((eleveId, n) {
      final ref = _col('notes').doc(Note.docId(eleveId, matiereId, periode));
      n == null ? batch.delete(ref) : batch.set(ref, n.toMap());
    });
    await batch.commit();
  }

  // ---------------- Application & conduite ----------------
  Stream<List<Comportement>> comportementsClasse(String classeId) => _col('comportements')
      .where('classeId', isEqualTo: classeId)
      .snapshots()
      .map((s) => s.docs.map(Comportement.fromDoc).toList());

  Stream<List<Comportement>> comportementsEleve(String eleveId) => _col('comportements')
      .where('eleveId', isEqualTo: eleveId)
      .snapshots()
      .map((s) => s.docs.map(Comportement.fromDoc).toList());

  Future<void> enregistrerComportements({
    required String classeId,
    required String periode,
    required Map<String, ({String application, String conduite})> valeurs,
  }) async {
    final batch = _db.batch();
    valeurs.forEach((eleveId, v) {
      batch.set(_col('comportements').doc(Comportement.docId(eleveId, periode)), {
        'eleveId': eleveId,
        'classeId': classeId,
        'periode': periode,
        'application': v.application,
        'conduite': v.conduite,
      });
    });
    await batch.commit();
  }

  // ---------------- Emploi du temps ----------------
  /// Tous les créneaux de l'école (nécessaire pour détecter les conflits
  /// d'enseignants et de salles entre classes).
  Stream<List<Creneau>> creneaux() =>
      _col('creneaux').snapshots().map((s) => s.docs.map(Creneau.fromDoc).toList());

  Future<void> enregistrerCreneau(Creneau c) =>
      _col('creneaux').doc(Creneau.docId(c.classeId, c.jour, c.plage)).set(c.toMap());

  Future<void> supprimerCreneau(String id) => _col('creneaux').doc(id).delete();

  // ---------------- Absences d'enseignants & remplacements ----------------
  Stream<List<AbsenceEnseignant>> absencesEnseignants() => _col('absencesEnseignants')
      .snapshots()
      .map((s) => s.docs.map(AbsenceEnseignant.fromDoc).toList()..sort((a, b) => b.debut.compareTo(a.debut)));

  /// Enregistre l'absence et un remplacement « à pourvoir » par cours touché.
  /// Un cours déjà traité (par une absence qui se chevauche) n'est pas écrasé.
  Future<int> declarerAbsence(AbsenceEnseignant a, List<Remplacement> Function(String absenceId) cours) async {
    final ref = a.id.isEmpty ? _col('absencesEnseignants').doc() : _col('absencesEnseignants').doc(a.id);
    final touches = cours(ref.id);
    final existants = (await _col('remplacements').where('enseignantAbsentId', isEqualTo: a.enseignantId).get())
        .docs
        .map((d) => d.id)
        .toSet();
    final batch = _db.batch()..set(ref, {...a.toMap(), 'creeLe': FieldValue.serverTimestamp()});
    var n = 0;
    for (final r in touches.where((r) => !existants.contains(r.id))) {
      batch.set(_col('remplacements').doc(r.id), r.toMap());
      n++;
    }
    await batch.commit();
    return n;
  }

  /// Supprime l'absence et les remplacements qui en découlent.
  Future<void> supprimerAbsence(String id) async {
    final lies = await _col('remplacements').where('absenceId', isEqualTo: id).get();
    final batch = _db.batch()..delete(_col('absencesEnseignants').doc(id));
    for (final d in lies.docs) {
      batch.delete(d.reference);
    }
    await batch.commit();
  }

  Stream<List<Remplacement>> remplacementsDuJour(String jourIso) => _col('remplacements')
      .where('date', isEqualTo: jourIso)
      .snapshots()
      .map((s) => s.docs.map(Remplacement.fromDoc).toList()..sort((a, b) => a.plage.compareTo(b.plage)));

  /// Remplacements de toute l'année (bilans, compteurs).
  Stream<List<Remplacement>> remplacements() =>
      _col('remplacements').snapshots().map((s) => s.docs.map(Remplacement.fromDoc).toList());

  Stream<List<Remplacement>> remplacementsClasse(String classeId) => _col('remplacements')
      .where('classeId', isEqualTo: classeId)
      .snapshots()
      .map((s) => s.docs.map(Remplacement.fromDoc).toList());

  Stream<List<Remplacement>> remplacementsAssures(String enseignantId) => _col('remplacements')
      .where('remplacantId', isEqualTo: enseignantId)
      .snapshots()
      .map((s) => s.docs.map(Remplacement.fromDoc).toList());

  Future<void> deciderRemplacement(String id, StatutRemplacement statut, {Enseignant? remplacant}) =>
      _col('remplacements').doc(id).update({
        'statut': statut.name,
        'remplacantId': statut == StatutRemplacement.remplace ? remplacant!.id : null,
        'remplacantNom': statut == StatutRemplacement.remplace ? remplacant!.nomComplet : '',
        'notification': FieldValue.delete(),
      });

  // ---------------- Présences ----------------
  Stream<FeuillePresence?> feuillePresence(String classeId, DateTime date) => _col('presences')
      .doc(FeuillePresence.docId(classeId, date))
      .snapshots()
      .map((d) => d.exists ? FeuillePresence.fromDoc(d) : null);

  Stream<List<FeuillePresence>> presencesDuJour(DateTime date) => _col('presences')
      .where('jour', isEqualTo: isoDay(date))
      .snapshots()
      .map((s) => s.docs.map(FeuillePresence.fromDoc).toList());

  /// Enregistre l'appel et tient à jour une fiche d'absence par élève
  /// (`absences/`) — c'est elle que consultent les parents.
  Future<void> enregistrerPresences(FeuillePresence f, String saisiPar) async {
    final batch = _db.batch();
    batch.set(_col('presences').doc(FeuillePresence.docId(f.classeId, f.date)),
        {...f.toMap(), 'saisiPar': saisiPar});
    f.statuts.forEach((eleveId, statut) {
      final ref = _col('absences').doc('${FeuillePresence.docId(f.classeId, f.date)}_$eleveId');
      if (statut == StatutPresence.present) {
        batch.delete(ref);
      } else {
        // merge : refaire l'appel ne doit pas effacer une justification déjà saisie.
        batch.set(
          ref,
          {
            'eleveId': eleveId,
            'classeId': f.classeId,
            'date': Timestamp.fromDate(DateTime(f.date.year, f.date.month, f.date.day)),
            'jour': isoDay(f.date),
            'statut': statut.name,
          },
          SetOptions(merge: true),
        );
      }
    });
    await batch.commit();
  }

  Stream<List<AbsenceEleve>> absencesEleve(String eleveId) =>
      _col('absences').where('eleveId', isEqualTo: eleveId).snapshots().map((s) =>
          s.docs.map(AbsenceEleve.fromDoc).toList()..sort((a, b) => b.date.compareTo(a.date)));

  /// Absences et retards de toute l'école depuis une date (suivi, bilans).
  Stream<List<AbsenceEleve>> absencesDepuis(DateTime debut) => _col('absences')
      .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(DateTime(debut.year, debut.month, debut.day)))
      .snapshots()
      .map((s) => s.docs.map(AbsenceEleve.fromDoc).toList()..sort((a, b) => b.date.compareTo(a.date)));

  /// Justifie une absence (direction, secrétariat) ; valide aussi celle envoyée par le parent.
  Future<void> justifierAbsence(String id, {required String motif, String note = '', required String par}) =>
      _col('absences').doc(id).update({
        'justifiee': true,
        'motif': motif,
        'note': note,
        'justifiePar': par,
        'dateJustification': FieldValue.serverTimestamp(),
        'justificationParent': FieldValue.delete(),
      });

  Future<void> annulerJustification(String id) => _col('absences').doc(id).update({
        'justifiee': false,
        'motif': '',
        'note': '',
        'justifiePar': FieldValue.delete(),
        'dateJustification': FieldValue.delete(),
      });

  /// Le parent propose une justification ; l'école la valide ou la refuse.
  Future<void> proposerJustification(String id, {required String motif, required String message}) =>
      _col('absences').doc(id).update({
        'justificationParent': {'motif': motif, 'message': message, 'date': FieldValue.serverTimestamp()},
      });

  Future<void> refuserJustification(String id) =>
      _col('absences').doc(id).update({'justificationParent': FieldValue.delete()});

  // ---------------- Rappels d'impayés ----------------
  /// Date du dernier rappel envoyé à chaque élève.
  Stream<Map<String, DateTime>> derniersRappels() => _col('rappels')
      .orderBy('date', descending: true)
      .limit(500)
      .snapshots()
      .map((s) {
        final r = <String, DateTime>{};
        for (final d in s.docs) {
          final date = readDate(d['date']);
          if (date != null) r.putIfAbsent(d['eleveId'] as String, () => date);
        }
        return r;
      });

  /// Trace un rappel envoyé depuis le téléphone (SMS / WhatsApp manuel).
  Future<void> noterRappelManuel({
    required String eleveId,
    required String canal,
    required String telephone,
    required double montant,
    required String par,
  }) =>
      _col('rappels').add({
        'eleveId': eleveId,
        'canal': canal,
        'mode': 'manuel',
        'telephone': telephone,
        'montant': montant,
        'statut': 'ouvert',
        'par': par,
        'date': FieldValue.serverTimestamp(),
      });

  // ---------------- Utilitaires ----------------
  /// Réserve [n] numéros consécutifs en une seule transaction.
  Future<List<String>> _reserverNumeros(String compteur, String prefixe, int n) async {
    if (n == 0) return const [];
    final ref = _ecole.collection('meta').doc('compteurs');
    final debut = await _db.runTransaction<int>((tx) async {
      final snap = await tx.get(ref);
      final courant = ((snap.data() ?? const {})[compteur] as num?)?.toInt() ?? 0;
      tx.set(ref, {compteur: courant + n}, SetOptions(merge: true));
      return courant + 1;
    });
    final annee = DateTime.now().year;
    return [for (var k = 0; k < n; k++) '$prefixe$annee-${(debut + k).toString().padLeft(5, '0')}'];
  }

  /// Numéro du compteur partagé ; sans réseau, un numéro tiré de [id]
  /// (unique), pour ne pas bloquer l'inscription ou l'encaissement.
  Future<String> _numeroOuProvisoire(String compteur, String prefixe, String id) async {
    try {
      return await _prochainNumero(compteur, prefixe).timeout(delaiReseau);
    } catch (_) {
      return '$prefixe${DateTime.now().year}-${id.substring(0, 6).toUpperCase()}';
    }
  }

  Future<String> _prochainNumero(String compteur, String prefixe) async {
    final ref = _ecole.collection('meta').doc('compteurs');
    final n = await _db.runTransaction<int>((tx) async {
      final snap = await tx.get(ref);
      final courant = ((snap.data() ?? const {})[compteur] as num?)?.toInt() ?? 0;
      tx.set(ref, {compteur: courant + 1}, SetOptions(merge: true));
      return courant + 1;
    });
    return '$prefixe${DateTime.now().year}-${n.toString().padLeft(5, '0')}';
  }
}
