import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAp79mEJQ0l9OWTrRsYstIOSVnGwWqmNtk',
    appId: '1:820965752252:web:5b43dc48c07272ae847fb9',
    messagingSenderId: '820965752252',
    projectId: 'leg-deformities',
    authDomain: 'leg-deformities.firebaseapp.com',
    storageBucket: 'leg-deformities.firebasestorage.app',
    measurementId: 'G-81C9Z2H6JR',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD6yNt8cj20rPqVn5RUkjr0KasqNge3uP0',
    appId: '1:820965752252:android:90a9b5d77c01cca1847fb9',
    messagingSenderId: '820965752252',
    projectId: 'leg-deformities',
    storageBucket: 'leg-deformities.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAYLgtFFth6DxsnigfwkV-IUa188ahCleA',
    appId: '1:820965752252:ios:3be26b4c6e36fa80847fb9',
    messagingSenderId: '820965752252',
    projectId: 'leg-deformities',
    storageBucket: 'leg-deformities.firebasestorage.app',
    iosBundleId: 'com.example.legDeformities',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAYLgtFFth6DxsnigfwkV-IUa188ahCleA',
    appId: '1:820965752252:ios:3be26b4c6e36fa80847fb9',
    messagingSenderId: '820965752252',
    projectId: 'leg-deformities',
    storageBucket: 'leg-deformities.firebasestorage.app',
    iosBundleId: 'com.example.legDeformities',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAp79mEJQ0l9OWTrRsYstIOSVnGwWqmNtk',
    appId: '1:820965752252:web:322309d18c852ef0847fb9',
    messagingSenderId: '820965752252',
    projectId: 'leg-deformities',
    authDomain: 'leg-deformities.firebaseapp.com',
    storageBucket: 'leg-deformities.firebasestorage.app',
    measurementId: 'G-Z1FNMRHH9H',
  );
}
