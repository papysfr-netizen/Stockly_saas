import 'dart:async';

/// Délai au-delà duquel on considère qu'une écriture attend le réseau.
/// Firestore garde alors l'écriture sur l'appareil et l'envoie dès le
/// retour de la connexion.
Duration delaiReseau = const Duration(seconds: 6);

/// Levée quand une écriture n'a pas pu être confirmée par le serveur dans le
/// délai : elle est enregistrée sur l'appareil, en attente d'envoi.
class EnAttenteDeReseau implements Exception {
  const EnAttenteDeReseau();
  @override
  String toString() => 'Enregistré sur cet appareil, envoi au retour du réseau.';
}

/// Attend l'écriture ; sans réponse du serveur dans le délai, ne bloque pas
/// (l'écriture reste en file d'attente).
Future<void> ecrireOuMettreEnAttente(Future<void> ecriture) async {
  try {
    await ecriture.timeout(delaiReseau);
  } on TimeoutException {
    // Écriture conservée localement par Firestore.
  }
}

const messageHorsLigne = 'Pas de réseau : enregistré sur cet appareil. '
    'Ce sera envoyé automatiquement au retour de la connexion.';
