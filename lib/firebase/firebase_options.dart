import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'dart:io' show Platform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    if (Platform.isIOS) {
      return ios;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAkLk1z7yQAVF6BVT4QnEjoFmpkoyYnMOo',
    appId: '1:652332502342:android:4a042aabe4a81fd8b96947',
    messagingSenderId: '652332502342',
    projectId: 'emergency-disaster-system',
    storageBucket: 'emergency-disaster-system.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAkLk1z7yQAVF6BVT4QnEjoFmpkoyYnMOo',
    appId: '1:652332502342:ios:d807a28808d31676b96947',
    messagingSenderId: '652332502342',
    projectId: 'emergency-disaster-system',
    storageBucket: 'emergency-disaster-system.firebasestorage.app',
    iosBundleId: 'com.example.emergencyApp',
  );
}
