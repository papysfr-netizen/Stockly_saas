import { initializeTestEnvironment, assertSucceeds, assertFails } from '@firebase/rules-unit-testing';
import { doc, setDoc, getDoc, getDocs, collection, query, where, writeBatch, deleteDoc, updateDoc, runTransaction } from 'firebase/firestore';
import fs from 'fs';

const env = await initializeTestEnvironment({
  projectId: 'demo-ecole',
  firestore: { rules: fs.readFileSync('../firestore.rules', 'utf8'), host: '127.0.0.1', port: 8080 },
});
const E = 'ecole1';
await env.withSecurityRulesDisabled(async (c) => {
  const db = c.firestore();
  await setDoc(doc(db, 'ecoles', E), { nom: 'Test', proprietaire: 'admin' });
  await setDoc(doc(db, 'users/admin'), { email: 'admin@x.fr', role: 'admin', ecoleId: E, classeIds: [], eleveIds: [] });
  await setDoc(doc(db, 'users/secr'), { email: 'secr@x.fr', role: 'secretariat', ecoleId: E, classeIds: [], eleveIds: [] });
  await setDoc(doc(db, 'users/prof'), { email: 'prof@x.fr', role: 'enseignant', ecoleId: E, classeIds: ['c1'], eleveIds: [] });
  await setDoc(doc(db, 'users/parent'), { email: 'parent@x.fr', role: 'parent', ecoleId: E, classeIds: [], eleveIds: ['e1'] });
  for (const [id, c] of [['e1', 'c1'], ['e2', 'c2']]) {
    await setDoc(doc(db, `ecoles/${E}/eleves/${id}`), { nom: id, classeId: c, actif: true });
    await setDoc(doc(db, `ecoles/${E}/notes/${id}_m_T1`), { eleveId: id, classeId: c, matiereId: 'm', trimestre: 1, valeur: 12, sur: 20 });
    await setDoc(doc(db, `ecoles/${E}/paiements/p${id}`), { eleveId: id, classeId: c, montant: 1000 });
    await setDoc(doc(db, `ecoles/${E}/absences/a${id}`), { eleveId: id, classeId: c, statut: 'absent' });
  }
  for (const [id, el, cl] of [['a-e1', 'e1', 'c1'], ['a-e2', 'e2', 'c2'], ['a-e3', 'e3', 'c2']]) {
    await setDoc(doc(db, `ecoles/${E}/absences/${id}`), { eleveId: el, classeId: cl, statut: 'absent', jour: '2026-11-30' });
  }
  await setDoc(doc(db, 'invitations/nouveau@x.fr'), { identifiant: 'nouveau@x.fr', role: 'parent', ecoleId: E, eleveIds: ['e2'] });
  await setDoc(doc(db, 'invitations/+2250707123456'), { identifiant: '+2250707123456', role: 'enseignant', ecoleId: E, classeIds: ['c1'], eleveIds: [] });
});

const as = (uid, email) => env.authenticatedContext(uid, { email }).firestore();
const asPhone = (uid, phone_number) => env.authenticatedContext(uid, { phone_number }).firestore();
const admin = as('admin', 'admin@x.fr'), secr = as('secr', 'secr@x.fr'), prof = as('prof', 'prof@x.fr'), parent = as('parent', 'parent@x.fr');
let ok = 0, ko = 0;
async function t(nom, p) { try { await p; ok++; console.log('✓', nom); } catch (e) { ko++; console.log('✗', nom, '-', e.message.split('\n')[0]); } }
const q = (db, col, f, v) => getDocs(query(collection(db, `ecoles/${E}/${col}`), where(f, '==', v)));

// Inscription d'un fondateur
const fondateur = as('fond', 'fond@x.fr');
await t('fondateur crée son école', assertSucceeds((() => { const b = writeBatch(fondateur);
  b.set(doc(fondateur, 'ecoles/ecole2'), { nom: 'B', proprietaire: 'fond' });
  b.set(doc(fondateur, 'users/fond'), { email: 'fond@x.fr', telephone: '', role: 'admin', ecoleId: 'ecole2', classeIds: [], eleveIds: [] });
  return b.commit(); })()));
const pirate = as('pirate', 'pirate@x.fr');
await t("un inconnu ne peut pas se déclarer admin d'une école", assertFails(setDoc(doc(pirate, 'users/pirate'), { email: 'pirate@x.fr', telephone: '', role: 'admin', ecoleId: E, classeIds: [], eleveIds: [] })));
// Inscription par invitation
const nouveau = as('nouveau', 'nouveau@x.fr');
await t('invité lit son invitation', assertSucceeds(getDoc(doc(nouveau, 'invitations/nouveau@x.fr'))));
await t("invité crée son profil et consomme l'invitation", assertSucceeds((() => { const b = writeBatch(nouveau);
  b.set(doc(nouveau, 'users/nouveau'), { email: 'nouveau@x.fr', telephone: '', role: 'parent', ecoleId: E, classeIds: [], eleveIds: ['e2'], invitation: 'nouveau@x.fr' });
  b.delete(doc(nouveau, 'invitations/nouveau@x.fr'));
  return b.commit(); })()));
await t("l'invité ne peut pas s'attribuer un autre rôle", assertFails(setDoc(doc(as('x', 'x@x.fr'), 'users/x'), { email: 'x@x.fr', telephone: '', role: 'admin', ecoleId: E, classeIds: [], eleveIds: [] })));

// Inscription par téléphone
const telInvite = asPhone('tel1', '+2250707123456');
const profilTel = { email: '', telephone: '+2250707123456', nom: 'Prof', role: 'enseignant', ecoleId: E, classeIds: ['c1'], eleveIds: [], invitation: '+2250707123456' };
await t('compte téléphone : lit son invitation', assertSucceeds(getDoc(doc(telInvite, 'invitations/+2250707123456'))));
await t("compte téléphone : ne lit pas l'invitation d'un autre", assertFails(getDoc(doc(asPhone('tel2', '+2250101010101'), 'invitations/+2250707123456'))));
await t("compte téléphone : ne peut pas s'ajouter des classes", assertFails(setDoc(doc(telInvite, 'users/tel1'), { ...profilTel, classeIds: ['c1', 'c2'] })));
await t("autre numéro : ne peut pas utiliser l'invitation", assertFails(setDoc(doc(asPhone('tel2', '+2250101010101'), 'users/tel2'), { ...profilTel, telephone: '+2250101010101' })));
await t('compte téléphone : rejoint son école par invitation', assertSucceeds((() => { const b = writeBatch(telInvite);
  b.set(doc(telInvite, 'users/tel1'), profilTel);
  b.delete(doc(telInvite, 'invitations/+2250707123456'));
  return b.commit(); })()));
const telFondateur = asPhone('tel3', '+221771234567');
await t('compte téléphone : crée une école', assertSucceeds((() => { const b = writeBatch(telFondateur);
  b.set(doc(telFondateur, 'ecoles/ecole3'), { nom: 'C', proprietaire: 'tel3' });
  b.set(doc(telFondateur, 'users/tel3'), { email: '', telephone: '+221771234567', role: 'admin', ecoleId: 'ecole3', classeIds: [], eleveIds: [] });
  return b.commit(); })()));
await t('compte téléphone : ne peut pas déclarer un autre numéro', assertFails(setDoc(doc(asPhone('tel4', '+22501'), 'users/tel4'), { email: '', telephone: '+2259999', role: 'admin', ecoleId: 'ecole3', classeIds: [], eleveIds: [] })));

// Parents
await t('parent : notes de son enfant (requête)', assertSucceeds(q(parent, 'notes', 'eleveId', 'e1')));
await t("parent : notes d'un autre élève refusées", assertFails(q(parent, 'notes', 'eleveId', 'e2')));
await t('parent : paiements de son enfant', assertSucceeds(q(parent, 'paiements', 'eleveId', 'e1')));
await t('parent : absences de son enfant', assertSucceeds(q(parent, 'absences', 'eleveId', 'e1')));
await t('parent : fiche de son enfant', assertSucceeds(getDoc(doc(parent, `ecoles/${E}/eleves/e1`))));
await t("parent : fiche d'un autre élève refusée", assertFails(getDoc(doc(parent, `ecoles/${E}/eleves/e2`))));
await t('parent : liste de tous les élèves refusée', assertFails(q(parent, 'eleves', 'actif', true)));
await t('parent ne peut pas écrire de note', assertFails(setDoc(doc(parent, `ecoles/${E}/notes/z`), { eleveId: 'e1', classeId: 'c1', valeur: 20, sur: 20 })));

// Enseignant
await t('enseignant : liste des élèves', assertSucceeds(q(prof, 'eleves', 'actif', true)));
await t('enseignant : note dans sa classe', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/notes/n1`), { eleveId: 'e1', classeId: 'c1', matiereId: 'm', trimestre: 1, valeur: 15, sur: 20 })));
await t('enseignant : note hors de sa classe refusée', assertFails(setDoc(doc(prof, `ecoles/${E}/notes/n2`), { eleveId: 'e2', classeId: 'c2', matiereId: 'm', trimestre: 1, valeur: 15, sur: 20 })));
await t('enseignant : cote de maternelle', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/notes/n4`), { eleveId: 'e1', classeId: 'c1', matiereId: 'm', periode: 'P1', cote: 'ECA', sur: 0 })));
await t('enseignant : cote inconnue refusée', assertFails(setDoc(doc(prof, `ecoles/${E}/notes/n5`), { eleveId: 'e1', classeId: 'c1', matiereId: 'm', periode: 'P1', cote: 'XYZ', sur: 0 })));
await t('enseignant : examen noté sur le double', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/notes/n6`), { eleveId: 'e1', classeId: 'c1', matiereId: 'm', periode: 'EX1', valeur: 35, sur: 40 })));
await t('enseignant : application et conduite de sa classe', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/comportements/e1_P1`), { eleveId: 'e1', classeId: 'c1', periode: 'P1', application: 'Bon', conduite: 'Élite' })));
await t('enseignant : conduite hors de sa classe refusée', assertFails(setDoc(doc(prof, `ecoles/${E}/comportements/e2_P1`), { eleveId: 'e2', classeId: 'c2', periode: 'P1', application: 'Bon', conduite: 'Bon' })));
await t('parent : conduite de son enfant', assertSucceeds(getDocs(query(collection(parent, `ecoles/${E}/comportements`), where('eleveId', '==', 'e1')))));
await t("parent : conduite d'un autre élève refusée", assertFails(getDocs(query(collection(parent, `ecoles/${E}/comportements`), where('eleveId', '==', 'e2')))));
await t('enseignant : note > 20 refusée', assertFails(setDoc(doc(prof, `ecoles/${E}/notes/n3`), { eleveId: 'e1', classeId: 'c1', matiereId: 'm', trimestre: 1, valeur: 25, sur: 20 })));
await t("enseignant : appel dans sa classe", assertSucceeds(setDoc(doc(prof, `ecoles/${E}/presences/c1_2026-11-27`), { classeId: 'c1', statuts: {} })));
await t('enseignant : pas accès aux paiements', assertFails(q(prof, 'paiements', 'eleveId', 'e1')));

// Secrétariat
await t('secrétariat : encaisse un paiement', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/paiements/p9`), { eleveId: 'e1', classeId: 'c1', montant: 5000 })));
await t('secrétariat : ne peut pas modifier un paiement', assertFails(updateDoc(doc(secr, `ecoles/${E}/paiements/p9`), { montant: 1 })));
await t('secrétariat : ne peut pas supprimer un paiement', assertFails(deleteDoc(doc(secr, `ecoles/${E}/paiements/p9`))));
await t('secrétariat : numérotation des reçus', assertSucceeds(runTransaction(secr, async (tx) => { const r = doc(secr, `ecoles/${E}/meta/compteurs`); await tx.get(r); tx.set(r, { recu: 1 }, { merge: true }); })));
await t('secrétariat : invite un parent', assertSucceeds(setDoc(doc(secr, 'invitations/p2@x.fr'), { identifiant: 'p2@x.fr', role: 'parent', ecoleId: E, eleveIds: ['e1'] }, { merge: true })));
await t('secrétariat : ne peut pas inviter un admin', assertFails(setDoc(doc(secr, 'invitations/a2@x.fr'), { identifiant: 'a2@x.fr', role: 'admin', ecoleId: E })));
await t('secrétariat : cherche un compte parent par e-mail', assertSucceeds(getDocs(query(collection(secr, 'users'), where('ecoleId', '==', E), where('email', '==', 'parent@x.fr')))));
await t('secrétariat : invite un parent par téléphone', assertSucceeds(setDoc(doc(secr, 'invitations/+2250505050505'), { identifiant: '+2250505050505', role: 'parent', ecoleId: E, eleveIds: ['e1'] }, { merge: true })));
await t('secrétariat : cherche un compte parent par téléphone', assertSucceeds(getDocs(query(collection(secr, 'users'), where('ecoleId', '==', E), where('telephone', '==', '+2250505050505')))));
await t('secrétariat : trace un rappel manuel', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/rappels/r1`), { eleveId: 'e1', canal: 'whatsapp', mode: 'manuel', montant: 1000 })));
await t('secrétariat : ne peut pas forger un rappel automatique', assertFails(setDoc(doc(secr, `ecoles/${E}/rappels/r2`), { eleveId: 'e1', canal: 'sms', mode: 'auto', statut: 'envoye' })));
await t("secrétariat : lit l'historique des rappels", assertSucceeds(getDocs(collection(secr, `ecoles/${E}/rappels`))));
await t("enseignant : pas accès aux rappels", assertFails(getDocs(collection(prof, `ecoles/${E}/rappels`))));
await t('parent : pas accès aux rappels', assertFails(getDocs(collection(parent, `ecoles/${E}/rappels`))));
await t('secrétariat : rattache un élève à un parent', assertSucceeds(updateDoc(doc(secr, 'users/parent'), { eleveIds: ['e1', 'e2'] })));
await t('secrétariat : ne peut pas changer un rôle', assertFails(updateDoc(doc(secr, 'users/parent'), { role: 'admin' })));
await t('secrétariat : ne peut pas créer de classe', assertFails(setDoc(doc(secr, `ecoles/${E}/classes/c9`), { nom: 'X' })));

// Emploi du temps
const creneau = { classeId: 'c1', jour: 1, plage: '07:30-08:20', matiereId: 'm', enseignantId: 'ens1', enseignantNom: 'M. Prof', salle: '' };
await t('admin : crée un créneau', assertSucceeds(setDoc(doc(admin, `ecoles/${E}/creneaux/c1_1_0730-0820`), creneau)));
await t('enseignant : lit les emplois du temps', assertSucceeds(getDocs(collection(prof, `ecoles/${E}/creneaux`))));
await t('parent : lit les emplois du temps', assertSucceeds(getDocs(collection(parent, `ecoles/${E}/creneaux`))));
await t('enseignant : ne modifie pas un créneau', assertFails(setDoc(doc(prof, `ecoles/${E}/creneaux/c1_1_0730-0820`), { ...creneau, salle: 'X' })));
await t('secrétariat : ne modifie pas un créneau', assertFails(deleteDoc(doc(secr, `ecoles/${E}/creneaux/c1_1_0730-0820`))));

// Absences d'élèves : justification
await t('parent : propose une justification pour son enfant', assertSucceeds(updateDoc(doc(parent, `ecoles/${E}/absences/a-e1`), { justificationParent: { motif: 'Maladie', message: 'Fièvre' } })));
await t('parent : ne se justifie pas lui-même', assertFails(updateDoc(doc(parent, `ecoles/${E}/absences/a-e1`), { justifiee: true })));
await t("parent : rien sur l'absence d'un autre élève", assertFails(updateDoc(doc(parent, `ecoles/${E}/absences/a-e3`), { justificationParent: { motif: 'Maladie' } })));
await t('enseignant : ne justifie pas', assertFails(updateDoc(doc(prof, `ecoles/${E}/absences/a-e1`), { justifiee: true, motif: 'Maladie' })));
await t("enseignant : refait l'appel (retard)", assertSucceeds(updateDoc(doc(prof, `ecoles/${E}/absences/a-e1`), { statut: 'retard' })));
await t('secrétariat : justifie une absence', assertSucceeds(updateDoc(doc(secr, `ecoles/${E}/absences/a-e1`), { justifiee: true, motif: 'Maladie', justifiePar: 'M. Kalala' })));
await t("secrétariat : ne change pas le type d'absence", assertFails(updateDoc(doc(secr, `ecoles/${E}/absences/a-e2`), { statut: 'retard' })));
await t('parent : plus de proposition une fois justifiée', assertFails(updateDoc(doc(parent, `ecoles/${E}/absences/a-e1`), { justificationParent: { motif: 'Autre' } })));
await t('parent : lit les absences de son enfant', assertSucceeds(getDocs(query(collection(parent, `ecoles/${E}/absences`), where('eleveId', '==', 'e1')))));

// Absences d'enseignants et remplacements
const remp = { absenceId: 'abs1', date: '2026-11-30', creneauId: 'c1_1_0730-0820', classeId: 'c1', jour: 1, plage: '07:30-08:20',
  matiereId: 'm', enseignantAbsentId: 'ens1', statut: 'aPourvoir' };
await t('secrétariat : déclare une absence et ses cours', assertSucceeds((() => { const b = writeBatch(secr);
  b.set(doc(secr, `ecoles/${E}/absencesEnseignants/abs1`), { enseignantId: 'ens1', debut: '2026-11-30', fin: '2026-11-30', motif: 'Maladie' });
  b.set(doc(secr, `ecoles/${E}/remplacements/2026-11-30_c1_1_0730-0820`), remp);
  return b.commit(); })()));
await t('secrétariat : désigne un remplaçant', assertSucceeds(updateDoc(doc(secr, `ecoles/${E}/remplacements/2026-11-30_c1_1_0730-0820`), { statut: 'remplace', remplacantId: 'ens2', remplacantNom: 'Mme X' })));
await t("enseignant : lit les absences d'enseignants", assertSucceeds(getDocs(collection(prof, `ecoles/${E}/absencesEnseignants`))));
await t("enseignant : ne déclare pas d'absence", assertFails(setDoc(doc(prof, `ecoles/${E}/absencesEnseignants/abs2`), { enseignantId: 'ens1' })));
await t('enseignant : ne se désigne pas remplaçant', assertFails(updateDoc(doc(prof, `ecoles/${E}/remplacements/2026-11-30_c1_1_0730-0820`), { remplacantId: 'prof' })));
await t('enseignant : voit ses remplacements', assertSucceeds(getDocs(query(collection(prof, `ecoles/${E}/remplacements`), where('remplacantId', '==', 'ens2')))));
await t('parent : voit les changements de la classe', assertSucceeds(getDocs(query(collection(parent, `ecoles/${E}/remplacements`), where('classeId', '==', 'c1')))));
await t("parent : pas accès aux absences d'enseignants", assertFails(getDocs(collection(parent, `ecoles/${E}/absencesEnseignants`))));
await t("secrétariat : lit l'historique des notifications", assertSucceeds(getDocs(collection(secr, `ecoles/${E}/notifications`))));
await t('secrétariat : ne forge pas de notification', assertFails(setDoc(doc(secr, `ecoles/${E}/notifications/n1`), { statut: 'envoye' })));
await t('enseignant : pas accès aux notifications', assertFails(getDocs(collection(prof, `ecoles/${E}/notifications`))));
await t('secrétariat : efface le statut d\'envoi en changeant la décision', assertSucceeds(updateDoc(doc(secr, `ecoles/${E}/remplacements/2026-11-30_c1_1_0730-0820`), { statut: 'etude', remplacantId: null, notification: null })));
await t('secrétariat : supprime une absence', assertSucceeds(deleteDoc(doc(secr, `ecoles/${E}/absencesEnseignants/abs1`))));

// Mobile Money
await t('secrétariat : encaisse par M-Pesa avec référence', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/paiements/mm1`), { eleveId: 'e1', classeId: 'c1', montant: 50, mode: 'M-Pesa', reference: 'PP261130.1200.A12345' })));
await t('référence trop longue refusée', assertFails(setDoc(doc(secr, `ecoles/${E}/paiements/mm2`), { eleveId: 'e1', classeId: 'c1', montant: 50, mode: 'M-Pesa', reference: 'X'.repeat(61) })));

// Bibliothèque numérique
const livre = (o) => ({ titre: 'Épreuve', url: 'https://drive.google.com/x', categorie: 'epreuves', classeId: 'c1', matiere: '', description: '', auteurNom: 'P', ...o });
await t('enseignant : publie pour sa classe', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b1`), livre({ auteurUid: 'prof' }))));
await t("enseignant : ne publie pas pour une autre classe", assertFails(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b2`), livre({ auteurUid: 'prof', classeId: 'c2' }))));
await t("enseignant : ne publie pas pour toute l'école", assertFails(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b3`), livre({ auteurUid: 'prof', classeId: null }))));
await t("enseignant : ne publie pas au nom d'un autre", assertFails(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b4`), livre({ auteurUid: 'admin' }))));
await t('lien non web refusé', assertFails(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b5`), livre({ auteurUid: 'prof', url: 'javascript:alert(1)' }))));
await t('catégorie inconnue refusée', assertFails(setDoc(doc(prof, `ecoles/${E}/bibliotheque/b6`), livre({ auteurUid: 'prof', categorie: 'x' }))));
await t("secrétariat : publie pour toute l'école", assertSucceeds(setDoc(doc(secr, `ecoles/${E}/bibliotheque/b7`), livre({ auteurUid: 'secr', classeId: null }))));
await t('parent : lit la bibliothèque', assertSucceeds(getDocs(collection(parent, `ecoles/${E}/bibliotheque`))));
await t('parent : ne publie pas', assertFails(setDoc(doc(parent, `ecoles/${E}/bibliotheque/b8`), livre({ auteurUid: 'parent', classeId: null }))));
await t('autre école : pas accès à la bibliothèque', assertFails(getDocs(collection(fondateur, `ecoles/${E}/bibliotheque`))));
await t("enseignant : ne modifie pas le document d'un autre", assertFails(updateDoc(doc(prof, `ecoles/${E}/bibliotheque/b7`), { titre: 'X' })));
await t('enseignant : ne retire pas le document d\'un autre', assertFails(deleteDoc(doc(prof, `ecoles/${E}/bibliotheque/b7`))));
await t('enseignant : modifie son document', assertSucceeds(updateDoc(doc(prof, `ecoles/${E}/bibliotheque/b1`), { titre: 'Épreuve + corrigé' })));
await t("enseignant : ne s'approprie pas un document", assertFails(updateDoc(doc(prof, `ecoles/${E}/bibliotheque/b1`), { auteurUid: 'autre' })));
await t('direction : retire un document', assertSucceeds(deleteDoc(doc(admin, `ecoles/${E}/bibliotheque/b1`))));

// Communiqués
const com = (o) => ({ titre: 'Congé', message: 'Pas de cours lundi', classeId: 'c1', auteurNom: 'X', envoyes: [], ...o });
await t('enseignant : communiqué pour sa classe', assertSucceeds(setDoc(doc(prof, `ecoles/${E}/communiques/k1`), com({ auteurUid: 'prof' }))));
await t("enseignant : pas de communiqué pour toute l'école", assertFails(setDoc(doc(prof, `ecoles/${E}/communiques/k2`), com({ auteurUid: 'prof', classeId: null }))));
await t('enseignant : pas pour une autre classe', assertFails(setDoc(doc(prof, `ecoles/${E}/communiques/k3`), com({ auteurUid: 'prof', classeId: 'c2' }))));
await t('secrétariat : communiqué à toute l\'école', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/communiques/k4`), com({ auteurUid: 'secr', classeId: null }))));
await t('création avec envois déjà cochés refusée', assertFails(setDoc(doc(secr, `ecoles/${E}/communiques/k5`), com({ auteurUid: 'secr', envoyes: ['e1'] }))));
await t('message vide refusé', assertFails(setDoc(doc(secr, `ecoles/${E}/communiques/k6`), com({ auteurUid: 'secr', message: '' }))));
await t('parent : lit les communiqués', assertSucceeds(getDocs(collection(parent, `ecoles/${E}/communiques`))));
await t('parent : ne publie pas', assertFails(setDoc(doc(parent, `ecoles/${E}/communiques/k7`), com({ auteurUid: 'parent', classeId: null }))));
await t('parent : ne coche pas les envois', assertFails(updateDoc(doc(parent, `ecoles/${E}/communiques/k1`), { envoyes: ['e1'] })));
await t('enseignant : coche les envois de sa classe', assertSucceeds(updateDoc(doc(prof, `ecoles/${E}/communiques/k1`), { envoyes: ['e1'] })));
await t("enseignant : ne coche pas les envois d'un communiqué d'école", assertFails(updateDoc(doc(prof, `ecoles/${E}/communiques/k4`), { envoyes: ['e1'] })));
await t("enseignant : ne modifie pas le communiqué d'un autre", assertFails(updateDoc(doc(prof, `ecoles/${E}/communiques/k4`), { titre: 'X' })));
await t('secrétariat : supprime un communiqué', assertSucceeds(deleteDoc(doc(secr, `ecoles/${E}/communiques/k1`))));
await t('autre école : pas accès aux communiqués', assertFails(getDocs(collection(fondateur, `ecoles/${E}/communiques`))));

// Fin d'année
const delib = { annee: '2026-2027', decisions: { e1: { decision: 'admis' } } };
await t('direction : enregistre une délibération', assertSucceeds(setDoc(doc(admin, `ecoles/${E}/deliberations/c1`), delib)));
await t('secrétariat : ne délibère pas', assertFails(setDoc(doc(secr, `ecoles/${E}/deliberations/c2`), delib)));
await t('enseignant : ne délibère pas', assertFails(setDoc(doc(prof, `ecoles/${E}/deliberations/c1`), delib)));
await t('enseignant : lit la délibération', assertSucceeds(getDoc(doc(prof, `ecoles/${E}/deliberations/c1`))));
await t('parent : ne lit pas les délibérations', assertFails(getDoc(doc(parent, `ecoles/${E}/deliberations/c1`))));
await t('direction : archive une note', assertSucceeds(setDoc(doc(admin, `ecoles/${E}/annees/2026-2027/notes/n1`), { eleveId: 'e1', classeId: 'c1', valeur: 8, sur: 10 })));
await t('direction : archive une feuille de présence', assertSucceeds(setDoc(doc(admin, `ecoles/${E}/annees/2026-2027/presences/p1`), { classeId: 'c1' })));
await t('direction : supprime une feuille de présence', assertSucceeds(deleteDoc(doc(admin, `ecoles/${E}/annees/2026-2027/presences/p1`))));
await t('parent : lit les archives de son enfant', assertSucceeds(getDoc(doc(parent, `ecoles/${E}/annees/2026-2027/notes/n1`))));
await t('secrétariat : ne modifie pas les archives', assertFails(setDoc(doc(secr, `ecoles/${E}/annees/2026-2027/notes/n2`), { eleveId: 'e1' })));
await t('enseignant : ne supprime pas une feuille de présence', assertFails(deleteDoc(doc(prof, `ecoles/${E}/presences/x`))));
await t("direction : passe un élève et reporte l'arriéré", assertSucceeds(updateDoc(doc(admin, `ecoles/${E}/eleves/e1`), { classeId: 'c2', anneePassage: '2026-2027', arriere: 40, redoublant: false })));

// Messagerie parents ↔ école (données propres : m1 en c1, m2 en c2 ; pm parent de m1 ; pp enseigne c1)
await env.withSecurityRulesDisabled(async (c) => {
  const db = c.firestore();
  await setDoc(doc(db, `ecoles/${E}/eleves/m1`), { nom: 'm1', classeId: 'c1', actif: true });
  await setDoc(doc(db, `ecoles/${E}/eleves/m2`), { nom: 'm2', classeId: 'c2', actif: true });
  await setDoc(doc(db, 'users/pm'), { email: 'pm@x.fr', role: 'parent', ecoleId: E, classeIds: [], eleveIds: ['m1'] });
  await setDoc(doc(db, 'users/pp'), { email: 'pp@x.fr', role: 'enseignant', ecoleId: E, classeIds: ['c1'], eleveIds: [] });
});
const pm = as('pm', 'pm@x.fr'), pp = as('pp', 'pp@x.fr');
const conv = (o) => ({ classeId: 'c1', eleveNom: 'E1', dernierMessage: 'Bonjour', dernierAuteur: 'P', luParEcole: false, luParParent: true, ...o });
const msg = (uid, deParent, o) => ({ texte: 'Bonjour', auteurUid: uid, auteurNom: 'X', deParent, ...o });
await t('parent : écrit au sujet de son enfant', assertSucceeds((() => { const b = writeBatch(pm);
  b.set(doc(pm, `ecoles/${E}/conversations/m1/messages/m1`), msg('pm', true));
  b.set(doc(pm, `ecoles/${E}/conversations/m1`), conv());
  return b.commit(); })()));
await t("parent : pas d'écriture pour un autre élève", assertFails(setDoc(doc(pm, `ecoles/${E}/conversations/m2/messages/m2`), msg('pm', true))));
await t('parent : ne se fait pas passer pour l\'école', assertFails(setDoc(doc(pm, `ecoles/${E}/conversations/m1/messages/m3`), msg('pm', false))));
await t('parent : ne signe pas au nom d\'un autre', assertFails(setDoc(doc(pm, `ecoles/${E}/conversations/m1/messages/m4`), msg('admin', true))));
await t('conversation : classe falsifiée refusée', assertFails(setDoc(doc(pm, `ecoles/${E}/conversations/m1`), conv({ classeId: 'c2' }))));
await t('parent : lit sa conversation', assertSucceeds(getDoc(doc(pm, `ecoles/${E}/conversations/m1`))));
await t('parent : lit les messages', assertSucceeds(getDocs(collection(pm, `ecoles/${E}/conversations/m1/messages`))));
await t("parent : pas la conversation d'un autre", assertFails(getDoc(doc(pm, `ecoles/${E}/conversations/m2`))));
await t('parent : ne liste pas toutes les conversations', assertFails(getDocs(collection(pm, `ecoles/${E}/conversations`))));
await t('enseignant : liste les conversations de sa classe', assertSucceeds(getDocs(query(collection(pp, `ecoles/${E}/conversations`), where('classeId', 'in', ['c1'])))));
await t("enseignant : pas celles d'une autre classe", assertFails(getDocs(query(collection(pp, `ecoles/${E}/conversations`), where('classeId', 'in', ['c2'])))));
await t('enseignant : répond', assertSucceeds(setDoc(doc(pp, `ecoles/${E}/conversations/m1/messages/m5`), msg('pp', false))));
await t("enseignant : n'écrit pas à un élève d'une autre classe", assertFails(setDoc(doc(pp, `ecoles/${E}/conversations/m2/messages/m6`), msg('pp', false))));
await t('secrétariat : liste toutes les conversations', assertSucceeds(getDocs(collection(secr, `ecoles/${E}/conversations`))));
await t('secrétariat : marque comme lu', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/conversations/m1`), { luParEcole: true, classeId: 'c1' }, { merge: true })));
await t('message : pas de modification', assertFails(updateDoc(doc(pm, `ecoles/${E}/conversations/m1/messages/m1`), { texte: 'X' })));
await t('message vide refusé', assertFails(setDoc(doc(secr, `ecoles/${E}/conversations/m1/messages/m7`), msg('secr', false, { texte: '' }))));
await t('autre école : pas accès aux messages', assertFails(getDocs(collection(fondateur, `ecoles/${E}/conversations/m1/messages`))));

// Inscription des parents par code
await t("direction : crée le code de l'école", assertSucceeds(setDoc(doc(admin, 'codesInscription/ABCD-2345'), { ecoleId: E, nomEcole: 'Test' })));
await t("secrétariat : ne crée pas de code", assertFails(setDoc(doc(secr, 'codesInscription/WXYZ-2345'), { ecoleId: E, nomEcole: 'Test' })));
await t("autre école : ne crée pas un code pour l'école", assertFails(setDoc(doc(fondateur, 'codesInscription/QQQQ-2345'), { ecoleId: E, nomEcole: 'Test' })));
const visiteur = asPhone('vis', '+243899999999');
await t('visiteur : lit un code', assertSucceeds(getDoc(doc(visiteur, 'codesInscription/ABCD-2345'))));
await t('visiteur : ne liste pas les codes', assertFails(getDocs(collection(visiteur, 'codesInscription'))));
const dem = (o) => ({ code: 'ABCD-2345', ecoleId: E, nomEcole: 'Test', nom: 'M. Vis', identifiant: '+243899999999', matricule: 'EL-1', enfant: '', statut: 'attente', ...o });
await t('visiteur : envoie sa demande', assertSucceeds(setDoc(doc(visiteur, 'demandesAcces/vis'), dem())));
await t('demande avec un faux code refusée', assertFails(setDoc(doc(visiteur, 'demandesAcces/vis'), dem({ code: 'ZZZZ-9999' }))));
await t("demande pour une autre école que celle du code refusée", assertFails(setDoc(doc(visiteur, 'demandesAcces/vis'), dem({ ecoleId: 'ecole2' }))));
await t("demande au nom d'un autre numéro refusée", assertFails(setDoc(doc(visiteur, 'demandesAcces/vis'), dem({ identifiant: '+243811111111' }))));
await t("demande sous l'uid d'un autre refusée", assertFails(setDoc(doc(visiteur, 'demandesAcces/autre'), dem())));
await t('un membre ayant déjà un profil ne fait pas de demande', assertFails(setDoc(doc(asPhone('parent', '+243899999999'), 'demandesAcces/parent'), dem())));
await t('visiteur : lit sa demande', assertSucceeds(getDoc(doc(visiteur, 'demandesAcces/vis'))));
await t("visiteur : ne s'auto-accepte pas", assertFails(updateDoc(doc(visiteur, 'demandesAcces/vis'), { statut: 'acceptee' })));
await t("secrétariat : liste les demandes de l'école", assertSucceeds(getDocs(query(collection(secr, 'demandesAcces'), where('ecoleId', '==', E)))));
await t("enseignant : ne voit pas les demandes", assertFails(getDocs(query(collection(prof, 'demandesAcces'), where('ecoleId', '==', E)))));
await t('secrétariat : refuse avec un motif', assertSucceeds(updateDoc(doc(secr, 'demandesAcces/vis'), { statut: 'refusee', motif: 'Matricule inconnu' })));
await t('visiteur : renvoie sa demande corrigée', assertSucceeds(setDoc(doc(visiteur, 'demandesAcces/vis'), dem({ matricule: 'EL-2' }))));
await t("secrétariat : invite le parent (acceptation)", assertSucceeds(setDoc(doc(secr, 'invitations/+243899999999'), { identifiant: '+243899999999', role: 'parent', ecoleId: E, eleveIds: ['e1'], nom: 'M. Vis' })));
await t('secrétariat : supprime la demande acceptée', assertSucceeds(deleteDoc(doc(secr, 'demandesAcces/vis'))));
await t('direction : désactive le code', assertSucceeds(deleteDoc(doc(admin, 'codesInscription/ABCD-2345'))));

// Frais : taux du jour, catégories
await t('secrétariat : met à jour le taux du jour', assertSucceeds(updateDoc(doc(secr, `ecoles/${E}`), { tauxCdf: 2850 })));
await t("secrétariat : ne modifie pas les catégories de frais", assertFails(updateDoc(doc(secr, `ecoles/${E}`), { rubriques: [] })));
await t("secrétariat : ne change pas le nom de l'école", assertFails(updateDoc(doc(secr, `ecoles/${E}`), { nom: 'X' })));
await t('taux négatif refusé', assertFails(updateDoc(doc(secr, `ecoles/${E}`), { tauxCdf: -1 })));
await t('enseignant : ne touche pas au taux', assertFails(updateDoc(doc(prof, `ecoles/${E}`), { tauxCdf: 1 })));
await t('direction : définit les catégories de frais', assertSucceeds(updateDoc(doc(admin, `ecoles/${E}`), { rubriques: [{ id: 'tranche1', nom: 'Minerval — 1re tranche', echeance: '2026-10-31' }] })));
await t('secrétariat : encaisse en CDF avec rubrique', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/paiements/cdf1`), { eleveId: 'e1', classeId: 'c1', montant: 17.54, devise: 'CDF', montantVerse: 50000, taux: 2850, rubriqueId: 'tranche1' })));

// Caisse et dépenses
const dep = (o) => ({ date: new Date(), libelle: 'Craies', montant: 12, devise: 'USD', categorie: 'Autre', mode: 'Espèces', ...o });
await t('secrétariat : saisit une dépense', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/depenses/d1`), dep())));
await t('dépense sans montant refusée', assertFails(setDoc(doc(secr, `ecoles/${E}/depenses/d2`), dep({ montant: 0 }))));
await t('secrétariat : ne modifie pas une dépense', assertFails(updateDoc(doc(secr, `ecoles/${E}/depenses/d1`), { montant: 1 })));
await t('secrétariat : ne supprime pas une dépense', assertFails(deleteDoc(doc(secr, `ecoles/${E}/depenses/d1`))));
await t('direction : corrige une dépense', assertSucceeds(updateDoc(doc(admin, `ecoles/${E}/depenses/d1`), { montant: 15 })));
await t('enseignant : pas accès aux dépenses', assertFails(getDocs(collection(prof, `ecoles/${E}/depenses`))));
await t('parent : pas accès aux dépenses', assertFails(getDocs(collection(parent, `ecoles/${E}/depenses`))));
await t('secrétariat : arrête la caisse', assertSucceeds(setDoc(doc(secr, `ecoles/${E}/arretes/2026-11-30`), { attendu: { USD: 88 }, compte: { USD: 88 }, par: 'K' })));
await t("secrétariat : ne réécrit pas un arrêté", assertFails(setDoc(doc(secr, `ecoles/${E}/arretes/2026-11-30`), { attendu: { USD: 88 }, compte: { USD: 100 }, par: 'K' })));
await t('direction : supprime une dépense', assertSucceeds(deleteDoc(doc(admin, `ecoles/${E}/depenses/d1`))));

// Espace élève (el1 : élève m1, données propres)
await env.withSecurityRulesDisabled(async (c) => {
  const db = c.firestore();
  await setDoc(doc(db, 'users/el1'), { email: 'el1@x.fr', role: 'eleve', ecoleId: E, classeIds: [], eleveIds: ['m1'] });
  await setDoc(doc(db, `ecoles/${E}/notes/m1_fr_P1`), { eleveId: 'm1', classeId: 'c1', matiereId: 'fr', periode: 'P1', valeur: 7, sur: 10 });
  await setDoc(doc(db, `ecoles/${E}/notes/m2_fr_P1`), { eleveId: 'm2', classeId: 'c2', matiereId: 'fr', periode: 'P1', valeur: 7, sur: 10 });
  await setDoc(doc(db, `ecoles/${E}/paiements/pm1`), { eleveId: 'm1', classeId: 'c1', montant: 10 });
});
const el1 = as('el1', 'el1@x.fr');
await t('élève : lit sa fiche', assertSucceeds(getDoc(doc(el1, `ecoles/${E}/eleves/m1`))));
await t("élève : pas la fiche d'un autre", assertFails(getDoc(doc(el1, `ecoles/${E}/eleves/m2`))));
await t('élève : lit ses notes', assertSucceeds(q(el1, 'notes', 'eleveId', 'm1')));
await t("élève : pas les notes d'un autre", assertFails(q(el1, 'notes', 'eleveId', 'm2')));
await t('élève : ne modifie pas ses notes', assertFails(setDoc(doc(el1, `ecoles/${E}/notes/m1_fr_P1`), { eleveId: 'm1', classeId: 'c1', valeur: 10, sur: 10 })));
await t('élève : lit ses absences', assertSucceeds(q(el1, 'absences', 'eleveId', 'm1')));
await t('élève : pas accès aux paiements', assertFails(q(el1, 'paiements', 'eleveId', 'm1')));
await t("élève : pas accès aux conversations", assertFails(getDoc(doc(el1, `ecoles/${E}/conversations/m1`))));
await t("élève : lit l'emploi du temps", assertSucceeds(getDocs(collection(el1, `ecoles/${E}/creneaux`))));
await t('élève : lit la bibliothèque', assertSucceeds(getDocs(collection(el1, `ecoles/${E}/bibliotheque`))));
await t('élève : ne publie pas dans la bibliothèque', assertFails(setDoc(doc(el1, `ecoles/${E}/bibliotheque/x`), { titre: 'x', url: 'https://x.cd', categorie: 'cours', classeId: 'c1', auteurUid: 'el1' })));
await t("secrétariat : invite un élève", assertSucceeds(setDoc(doc(secr, 'invitations/eleve2@x.fr'), { identifiant: 'eleve2@x.fr', role: 'eleve', ecoleId: E, eleveIds: ['m2'], classeIds: [] })));
await t("secrétariat : n'invite pas un enseignant", assertFails(setDoc(doc(secr, 'invitations/prof9@x.fr'), { identifiant: 'prof9@x.fr', role: 'enseignant', ecoleId: E, classeIds: ['c1'] })));
const el2 = as('el2', 'eleve2@x.fr');
await t("l'élève invité crée son profil", assertSucceeds((() => { const b = writeBatch(el2);
  b.set(doc(el2, 'users/el2'), { email: 'eleve2@x.fr', telephone: '', role: 'eleve', ecoleId: E, classeIds: [], eleveIds: ['m2'], invitation: 'eleve2@x.fr' });
  b.delete(doc(el2, 'invitations/eleve2@x.fr'));
  return b.commit(); })()));

// Direction & isolation entre écoles
await t('admin : crée une classe', assertSucceeds(setDoc(doc(admin, `ecoles/${E}/classes/c9`), { nom: 'CM2' })));
await t('admin : invite un enseignant', assertSucceeds(setDoc(doc(admin, 'invitations/prof2@x.fr'), { identifiant: 'prof2@x.fr', role: 'enseignant', ecoleId: E, classeIds: ['c1'] })));
await t("admin d'une autre école : aucun accès", assertFails(q(fondateur, 'eleves', 'actif', true)));
await t("autre école : pas d'accès aux emplois du temps", assertFails(getDocs(collection(fondateur, `ecoles/${E}/creneaux`))));
await t("autre école : ne peut pas écraser une invitation", assertFails(setDoc(doc(fondateur, 'invitations/p2@x.fr'), { identifiant: 'p2@x.fr', role: 'parent', ecoleId: 'ecole2' })));

console.log(`\n${ok} réussis, ${ko} échoués`);
await env.cleanup();
process.exit(ko ? 1 : 0);
