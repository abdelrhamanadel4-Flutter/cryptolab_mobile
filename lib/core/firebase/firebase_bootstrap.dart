import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';

/// Initializes Firebase from the generated FlutterFire project options.
class FirebaseBootstrap {
  FirebaseBootstrap._();

  static bool _isReady = false;
  static String? _error;

  static bool get isReady => _isReady;
  static String? get error => _error;

  static Future<bool> initialize() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      _isReady = true;
      _error = null;
    } catch (error) {
      _isReady = false;
      _error = error.toString();
      debugPrint('Firebase initialization failed: $error');
    }
    return _isReady;
  }
}
