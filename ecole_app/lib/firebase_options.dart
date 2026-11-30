// Configuration Firebase de l'application (projet gestion-ecole-2e2e8).
// Web : renseigné depuis la console Firebase. Android / iOS : encore à enregistrer
// (console Firebase > Ajouter une application), valeurs « REMPLACER » d'ici là.
// Ces valeurs ne sont pas secrètes : la sécurité repose sur firestore.rules.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return ios;
      default:
        return web;
    }
  }

  // Projet Firebase « gestion-ecole » (application web « ecole-web »).
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAwGSLqaS0Zp3HkXejlhFHpps6ivTdJPdA',
    appId: '1:862246511443:web:242c4824ac9bfc95bab7a6',
    messagingSenderId: '862246511443',
    projectId: 'gestion-ecole-2e2e8',
    authDomain: 'gestion-ecole-2e2e8.firebaseapp.com',
    storageBucket: 'gestion-ecole-2e2e8.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'REMPLACER',
    appId: 'REMPLACER',
    messagingSenderId: 'REMPLACER',
    projectId: 'REMPLACER',
    storageBucket: 'REMPLACER.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'REMPLACER',
    appId: 'REMPLACER',
    messagingSenderId: 'REMPLACER',
    projectId: 'REMPLACER',
    storageBucket: 'REMPLACER.appspot.com',
    iosBundleId: 'com.example.ecoleApp',
  );
}
