/// Single source of truth for build-time configuration.
///
/// Values are injected with `--dart-define`, so no secret is stored in the
/// repository. Example:
///
/// ```sh
/// flutter run \
///   --dart-define=CRYPTOLAB_API_BASE_URL=https://cryptolab-backend.vercel.app \
///   --dart-define=FIREBASE_PROJECT_ID=my-project
/// ```
class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'CRYPTOLAB_API_BASE_URL',
    defaultValue: 'https://cryptolab-backend.vercel.app',
  );

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // ---------------------------------------------------------------------
  // Firebase configuration.
  //
  // Firebase client identifiers are configuration, not secrets. They are
  // supplied at build time so the repository never contains fake or real
  // project credentials. `flutterfire configure` can also overwrite
  // `lib/firebase_options.dart` with a generated file.
  // ---------------------------------------------------------------------
  static const String firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );
  static const String firebaseApiKey = String.fromEnvironment(
    'FIREBASE_API_KEY',
  );
  static const String firebaseAppId = String.fromEnvironment(
    'FIREBASE_APP_ID',
  );
  static const String firebaseMessagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const String firebaseAuthDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
  );
  static const String firebaseStorageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
  );
  static const String firebaseIosAppId = String.fromEnvironment(
    'FIREBASE_IOS_APP_ID',
  );
  static const String firebaseIosBundleId = String.fromEnvironment(
    'FIREBASE_IOS_BUNDLE_ID',
    defaultValue: 'com.cryptolab.cryptolabMobile',
  );

  /// True when enough Firebase values exist to attempt initialization.
  static bool get isFirebaseConfigured =>
      firebaseProjectId.isNotEmpty &&
      firebaseApiKey.isNotEmpty &&
      firebaseAppId.isNotEmpty;

  static const String appVersion = '1.0.0';

  static const String chatKeyStoragePrefix = 'cryptolab_chat_key_';

  static const int chatMessageMaxLength = 220;
}
