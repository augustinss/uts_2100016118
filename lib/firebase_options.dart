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
    apiKey: 'AIzaSyBG_9OwT-cu_rH8_csGfBlVmK-Wd1l-CKA',
    appId: '1:453932623542:web:19c76c001c5478089a2817',
    messagingSenderId: '453932623542',
    projectId: 'uts-2100016118',
    authDomain: 'uts-2100016118.firebaseapp.com',
    storageBucket: 'uts-2100016118.firebasestorage.app',
    measurementId: 'G-G75CZ8H2NL',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDYXF7k8d1Rhq7Ds-Xog3YgiIoUZt5XTvs',
    appId: '1:453932623542:android:a76270d748dc38fa9a2817',
    messagingSenderId: '453932623542',
    projectId: 'uts-2100016118',
    storageBucket: 'uts-2100016118.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB3sDEkE9FRrOkduk3GmjHhIdXvHSR4R2M',
    appId: '1:453932623542:ios:f829966098a2715f9a2817',
    messagingSenderId: '453932623542',
    projectId: 'uts-2100016118',
    storageBucket: 'uts-2100016118.firebasestorage.app',
    iosBundleId: 'com.example.uts',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyB3sDEkE9FRrOkduk3GmjHhIdXvHSR4R2M',
    appId: '1:453932623542:ios:f829966098a2715f9a2817',
    messagingSenderId: '453932623542',
    projectId: 'uts-2100016118',
    storageBucket: 'uts-2100016118.firebasestorage.app',
    iosBundleId: 'com.example.uts',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBG_9OwT-cu_rH8_csGfBlVmK-Wd1l-CKA',
    appId: '1:453932623542:web:5b4221e5daaa66959a2817',
    messagingSenderId: '453932623542',
    projectId: 'uts-2100016118',
    authDomain: 'uts-2100016118.firebaseapp.com',
    storageBucket: 'uts-2100016118.firebasestorage.app',
    measurementId: 'G-HWGZP5GYS8',
  );
}
