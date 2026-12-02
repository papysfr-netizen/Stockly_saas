import '../core/format.dart';
import '../models/depense.dart';
import '../models/scolarite.dart';

/// Un mouvement de la caisse (espèces) ou d'un compte (Mobile Money, banque).
class MouvementCaisse {
  const MouvementCaisse({
    required this.date,
    required this.libelle,
    required this.montant,
    required this.devise,
    required this.mode,
    this.entree = true,
    this.paiement,
    this.depense,
  });
  final DateTime date;
  final String libelle;
  final double montant; // positif ; [entree] donne le sens
  final String devise;
  final String mode;
  final bool entree;
  final Paiement? paiement;
  final Depense? depense;

  bool get especes => mode == 'Espèces';
}

/// Montant et devise réellement versés pour un paiement.
(double, String) versement(Paiement p, String deviseEcole) =>
    p.montantVerse != null && p.devise.isNotEmpty ? (p.montantVerse!, p.devise) : (p.montant, deviseEcole);

List<MouvementCaisse> mouvements(Iterable<Paiement> paiements, Iterable<Depense> depenses, String deviseEcole) => [
      for (final p in paiements)
        MouvementCaisse(
          date: p.date,
          libelle: '${p.motif} · reçu ${p.recuNumero}',
          montant: versement(p, deviseEcole).$1,
          devise: versement(p, deviseEcole).$2,
          mode: p.mode.isEmpty ? 'Espèces' : p.mode,
          paiement: p,
        ),
      for (final d in depenses)
        MouvementCaisse(
          date: d.date,
          libelle: d.libelle,
          montant: d.montant,
          devise: d.devise,
          mode: d.mode,
          entree: false,
          depense: d,
        ),
    ]..sort((a, b) => a.date.compareTo(b.date));

bool _memeJour(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Bilan de la caisse (espèces) pour un jour et une devise : solde
/// d'ouverture (dernier arrêté compté avant ce jour, puis mouvements
/// depuis), entrées, sorties et solde attendu en fin de journée.
class BilanCaisse {
  BilanCaisse(this.ouverture, this.entrees, this.sorties);
  final double ouverture;
  final double entrees;
  final double sorties;
  double get attendu => ouverture + entrees - sorties;
}

BilanCaisse bilanCaisse({
  required DateTime jour,
  required String devise,
  required List<MouvementCaisse> tous,
  required List<ArreteCaisse> arretes,
}) {
  final cle = isoDay(jour);
  final precedents = arretes.where((a) => a.jour.compareTo(cle) < 0).toList()..sort((a, b) => a.jour.compareTo(b.jour));
  final base = precedents.lastOrNull;
  var ouverture = base?.compte[devise] ?? 0;
  double entrees = 0, sorties = 0;
  for (final m in tous) {
    if (!m.especes || m.devise != devise) continue;
    final j = isoDay(m.date);
    if (j.compareTo(cle) > 0) continue;
    if (base != null && j.compareTo(base.jour) <= 0) continue;
    final v = m.entree ? m.montant : -m.montant;
    if (_memeJour(m.date, jour)) {
      if (m.entree) {
        entrees += m.montant;
      } else {
        sorties += m.montant;
      }
    } else {
      ouverture += v;
    }
  }
  return BilanCaisse(ouverture, entrees, sorties);
}
