import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../models/frais.dart';

/// Tableau « catégorie : payé / dû, reste, en retard ».
class SituationFraisVue extends StatelessWidget {
  const SituationFraisVue({super.key, required this.lignes, required this.devise, required this.jour});
  final List<LigneFrais> lignes;
  final String devise;
  final DateTime jour;

  @override
  Widget build(BuildContext context) {
    if (lignes.where((l) => l.rubriqueId != null).isEmpty) return const SizedBox.shrink();
    String m(double v) => formatMontant(v, devise: devise);
    final petit = Theme.of(context).textTheme.bodySmall;
    return Column(children: [
      for (final l in lignes)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(children: [
            Icon(
              l.reste == 0 ? Icons.check_circle : (l.enRetard(jour) ? Icons.error : Icons.schedule),
              size: 18,
              color: l.reste == 0
                  ? context.etat.succes
                  : (l.enRetard(jour) ? Theme.of(context).colorScheme.error : context.etat.attention),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.libelle),
                Text(
                  [
                    '${m(l.paye)} / ${m(l.du)}',
                    if (l.echeance != null) 'avant le ${formatDate(l.echeance)}',
                    if (l.enRetard(jour)) 'EN RETARD',
                  ].join(' · '),
                  style: petit?.copyWith(color: l.enRetard(jour) ? Theme.of(context).colorScheme.error : null),
                ),
              ]),
            ),
            if (l.reste > 0) Text(m(l.reste), style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
        ),
    ]);
  }
}
