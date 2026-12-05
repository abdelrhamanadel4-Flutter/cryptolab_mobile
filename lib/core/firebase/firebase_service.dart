import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_bootstrap.dart';

/// Central, guarded access to Firebase instances.
///
/// Feature data sources call this instead of resolving Firebase objects from
/// the service locator, so the app keeps working (learning content, playground
/// and simulations) when no Firebase project is configured.
class FirebaseService {
  FirebaseService._();

  static bool get isReady => FirebaseBootstrap.isReady;

  static FirebaseAuth get auth => FirebaseAuth.instance;

  static FirebaseFirestore get firestore => FirebaseFirestore.instance;

  static User? get currentUser => isReady ? auth.currentUser : null;

  static String? get uid => currentUser?.uid;
}
