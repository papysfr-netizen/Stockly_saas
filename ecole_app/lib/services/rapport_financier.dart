import 'package:intl/intl.dart';

import '../models/classe.dart';
import '../models/depense.dart';
import '../models/ecole.dart';
import '../models/eleve.dart';
import '../models/frais.dart';
import '../models/scolarite.dart';
import 'caisse.dart';
import 'calculs.dart';

/// Une cellule du rapport : texte, ou montant dans une devise.
typedef Montant = ({double v, String devise});

/// Un tableau du rapport.
class SectionRapport {
  SectionRapport(this.titre, this.entetes, this.lignes, {this.total, this.note = ''});
  final String titre;
  final List<String> entetes;
  final List<List<Object>> lignes; // String ou Montant
  final List<Object>? total;
  final String note;
}

/// Périodes proposées : mois, trimestres scolaires, année.
List<({String nom, DateTime debut, DateTime fin})> periodesRapport(String anneeScolaire, DateTime jour) {
  final a = int.tryParse(anneeScolaire.split('-').first) ?? (jour.month >= 9 ? jour.year : jour.year - 1);
  final moisDebut = DateTime(jour.year, jour.month);
  final moisPrec = DateTime(jour.year, jour.month - 1);
  String nomMois(DateTime d) => DateFormat('MMMM yyyy', 'fr_FR').format(d);
  return [
    (nom: 'Ce mois-ci (${nomMois(moisDebut)})', debut: moisDebut, fin: DateTime(jour.year, jour.month + 1, 0)),
    (nom: 'Mois dernier (${nomMois(moisPrec)})', debut: moisPrec, fin: DateTime(jour.year, jour.month, 0)),
    (nom: '1er trimestre (septembre-décembre $a)', debut: DateTime(a, 9), fin: DateTime(a, 12, 31)),
    (nom: '2e trimestre (janvier-mars ${a + 1})', debut: DateTime(a + 1, 1), fin: DateTime(a + 1, 3, 31)),
    (nom: '3e trimestre (avril-août ${a + 1})', debut: DateTime(a + 1, 4), fin: DateTime(a + 1, 8, 31)),
    (nom: 'Année scolaire $anneeScolaire', debut: DateTime(a, 8), fin: DateTime(a + 1, 8, 31)),
  ];
}

/// Rapport financier d'une période : encaissements (par catégorie, mode,
/// devise versée, classe, mois), dépenses (par catégorie), résultat, et
/// situation des frais à la fin de la période (attendu, encaissé, reste,
/// retards).
List<SectionRapport> rapportFinancier({
  required Ecole ecole,
  required List<Classe> classes,
  required List<Eleve> eleves,
  required List<Paiement> paiements,
  required List<Depense> depenses,
  required DateTime debut,
  required DateTime fin,
}) {
  final dev = ecole.devise;
  Montant m(double v, [String? d]) => (v: v, devise: d ?? dev);
  final finJour = DateTime(fin.year, fin.month, fin.day, 23, 59, 59);
  bool dans(DateTime d) => !d.isBefore(debut) && !d.isAfter(finJour);
  final enc = paiements.where((p) => dans(p.date)).toList();
  final dep = depenses.where((d) => dans(d.date)).toList();
  final totalEnc = enc.fold<double>(0, (s, p) => s + p.montant);
  double enDevise(Depense d) => convertir(d.montant, de: d.devise, vers: dev, tauxCdf: ecole.tauxCdf);
  final totalDep = dep.fold<double>(0, (s, d) => s + enDevise(d));

  Map<String, double> somme<T>(Iterable<T> xs, String Function(T) cle, double Function(T) v) {
    final r = <String, double>{};
    for (final x in xs) {
      r[cle(x)] = (r[cle(x)] ?? 0) + v(x);
    }
    return r;
  }

  final nomsRubriques = {for (final r in ecole.rubriques) r.id: r.nom};
  final parRubrique = somme<Paiement>(enc, (p) => nomsRubriques[p.rubriqueId] ?? (p.motif.isEmpty ? 'Autre' : p.motif), (p) => p.montant);
  final parMode = totauxParMode(enc);
  final parDevise = <String, double>{};
  for (final p in enc) {
    final (v, d) = versement(p, dev);
    parDevise[d] = (parDevise[d] ?? 0) + v;
  }
  final nomsClasses = {for (final c in classes) c.id: c.nom};
  final parClasse = somme<Paiement>(enc, (p) => nomsClasses[p.classeId] ?? 'Classe supprimée', (p) => p.montant);
  final parMois = somme<Paiement>(enc, (p) => DateFormat('yyyy-MM').format(p.date), (p) => p.montant);
  final depParCat = somme<Depense>(dep, (d) => d.categorie, enDevise);
  final depParDevise = somme<Depense>(dep, (d) => d.devise, (d) => d.montant);

  // Situation des frais à la fin de la période (élèves inscrits).
  final jusqua = paiements.where((p) => !p.date.isAfter(finJour));
  final parEleve = <String, List<Paiement>>{};
  for (final p in jusqua) {
    parEleve.putIfAbsent(p.eleveId, () => []).add(p);
  }
  final classeParId = {for (final c in classes) c.id: c};
  final situation = <List<Object>>[];
  double tAtt = 0, tPaye = 0, tReste = 0, tRetard = 0;
  for (final c in classes) {
    final dansClasse = eleves.where((e) => e.classeId == c.id).toList();
    if (dansClasse.isEmpty) continue;
    double att = 0, paye = 0, reste = 0, retard = 0;
    for (final e in dansClasse) {
      final du = c.fraisScolarite + e.arriere;
      final ps = parEleve[e.id] ?? const <Paiement>[];
      att += du;
      paye += ps.fold<double>(0, (s, p) => s + p.montant);
      reste += resteAPayer(du, ps);
      retard += situationFrais(
        rubriques: ecole.rubriques,
        montants: classeParId[e.classeId]?.montants ?? const {},
        paiements: ps,
        arriere: e.arriere,
      ).where((l) => l.enRetard(finJour)).fold<double>(0, (s, l) => s + l.reste);
    }
    tAtt += att;
    tPaye += paye;
    tReste += reste;
    tRetard += retard;
    situation.add([c.nom, '${dansClasse.length}', m(att), m(paye), m(reste), m(retard),
      att == 0 ? '-' : '${((att - reste) * 100 / att).toStringAsFixed(1)} %']);
  }

  List<List<Object>> lignes(Map<String, double> x, {String? devise}) =>
      [for (final e in x.entries) [e.key, m(e.value, devise)]];

  return [
    SectionRapport('Résumé', ['', 'Montant'], [
      ['Encaissements', m(totalEnc)],
      ['Dépenses', m(totalDep)],
    ], total: ['Résultat de la période', m(totalEnc - totalDep)],
        note: ecole.tauxCdf > 0 && dep.any((d) => d.devise != dev)
            ? 'Dépenses en autre devise converties au taux actuel (1 USD = ${NumberFormat('#,##0.##', 'fr_FR').format(ecole.tauxCdf)} CDF).'
            : ''),
    SectionRapport('Encaissements par catégorie de frais', ['Catégorie', 'Montant'],
        lignes(Map.fromEntries(parRubrique.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))),
        total: ['Total', m(totalEnc)]),
    SectionRapport('Encaissements par mode de paiement', ['Mode', 'Montant'], lignes(parMode), total: ['Total', m(totalEnc)]),
    SectionRapport('Argent reçu par devise (montants versés)', ['Devise', 'Montant'],
        [for (final e in parDevise.entries) [e.key, m(e.value, e.key)]]),
    SectionRapport('Encaissements par classe', ['Classe', 'Montant'],
        lignes(Map.fromEntries(parClasse.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))),
        total: ['Total', m(totalEnc)]),
    if (parMois.length > 1)
      SectionRapport('Encaissements par mois', ['Mois', 'Montant'], [
        for (final e in (parMois.entries.toList()..sort((a, b) => a.key.compareTo(b.key))))
          [DateFormat('MMMM yyyy', 'fr_FR').format(DateTime.parse('${e.key}-01')), m(e.value)],
      ]),
    SectionRapport('Dépenses par catégorie', ['Catégorie', 'Montant'],
        lignes(Map.fromEntries(depParCat.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))),
        total: ['Total', m(totalDep)]),
    if (depParDevise.length > 1 || (depParDevise.isNotEmpty && !depParDevise.containsKey(dev)))
      SectionRapport('Dépenses par devise (montants payés)', ['Devise', 'Montant'],
          [for (final e in depParDevise.entries) [e.key, m(e.value, e.key)]]),
    SectionRapport(
      'Situation des frais au ${DateFormat('d MMMM yyyy', 'fr_FR').format(fin)}',
      ['Classe', 'Élèves', 'Attendu', 'Payé', 'Reste', 'En retard', 'Recouvrement'],
      situation,
      total: ['Total', '${eleves.length}', m(tAtt), m(tPaye), m(tReste), m(tRetard),
        tAtt == 0 ? '-' : '${((tAtt - tReste) * 100 / tAtt).toStringAsFixed(1)} %'],
    ),
  ];
}
