import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firebase/firebase_service.dart';
import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../domain/entities/app_user.dart';
import 'auth_remote_data_source.dart';

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  static const String _usersCollection = 'users';

  @override
  bool get isConfigured => FirebaseService.isReady;

  @override
  AppUser? get currentUser => _mapUser(FirebaseService.currentUser);

  @override
  Stream<AppUser?> authStateChanges() {
    if (!isConfigured) return Stream<AppUser?>.value(null);
    return FirebaseService.auth.authStateChanges().map(_mapUser);
  }

  @override
  Future<ApiResult<AppUser>> signIn({
    required String email,
    required String password,
  }) async {
    if (!isConfigured) return const ApiResult.failure(_notConfigured);
    try {
      final credential = await FirebaseService.auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return ApiResult.success(_mapUser(credential.user)!);
    } on FirebaseAuthException catch (error) {
      return ApiResult.failure(_authError(error));
    } catch (error) {
      return ApiResult.failure(_unknownError(error));
    }
  }

  @override
  Future<ApiResult<AppUser>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (!isConfigured) return const ApiResult.failure(_notConfigured);
    try {
      final credential = await FirebaseService.auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
      final user = credential.user!;
      final trimmedName = name.trim();
      if (trimmedName.isNotEmpty) {
        await user.updateDisplayName(trimmedName);
      }
      await FirebaseService.firestore
          .collection(_usersCollection)
          .doc(user.uid)
          .set({
            'uid': user.uid,
            'displayName': trimmedName,
            'email': user.email,
            'photoUrl': user.photoURL,
            'createdAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
      await _upsertPublicProfile(user);
      return ApiResult.success(_mapUser(user)!);
    } on FirebaseAuthException catch (error) {
      return ApiResult.failure(_authError(error));
    } catch (error) {
      return ApiResult.failure(_unknownError(error));
    }
  }

  @override
  Future<ApiResult<void>> signOut() async {
    if (!isConfigured) return const ApiResult.failure(_notConfigured);
    try {
      await FirebaseService.auth.signOut();
      return const ApiResult.success(null);
    } on FirebaseAuthException catch (error) {
      return ApiResult.failure(_authError(error));
    } catch (error) {
      return ApiResult.failure(_unknownError(error));
    }
  }

  @override
  Future<ApiResult<void>> sendPasswordReset(String email) async {
    if (!isConfigured) return const ApiResult.failure(_notConfigured);
    try {
      await FirebaseService.auth.sendPasswordResetEmail(email: email.trim());
      return const ApiResult.success(null);
    } on FirebaseAuthException catch (error) {
      return ApiResult.failure(_authError(error));
    } catch (error) {
      return ApiResult.failure(_unknownError(error));
    }
  }

  @override
  Future<ApiResult<AppUser>> updateProfile({
    String? displayName,
    String? photoUrl,
  }) async {
    if (!isConfigured) return const ApiResult.failure(_notConfigured);
    try {
      final user = FirebaseService.auth.currentUser;
      if (user == null) {
        return const ApiResult.failure(
          ApiErrorModel(code: 'unauthorized', message: 'Not signed in'),
        );
      }
      final trimmedName = displayName?.trim();
      if (trimmedName != null && trimmedName.isNotEmpty) {
        await user.updateDisplayName(trimmedName);
      }
      final trimmedPhoto = photoUrl?.trim();
      if (trimmedPhoto != null) {
        await user.updatePhotoURL(trimmedPhoto.isEmpty ? null : trimmedPhoto);
      }
      await FirebaseService.firestore
          .collection(_usersCollection)
          .doc(user.uid)
          .set({
            'uid': user.uid,
            'displayName': user.displayName,
            'email': user.email,
            'photoUrl': user.photoURL,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
      await _upsertPublicProfile(user);
      final refreshed = FirebaseService.auth.currentUser ?? user;
      return ApiResult.success(_mapUser(refreshed)!);
    } on FirebaseAuthException catch (error) {
      return ApiResult.failure(_authError(error));
    } catch (error) {
      return ApiResult.failure(_unknownError(error));
    }
  }

  Future<void> _upsertPublicProfile(User user) => FirebaseService.firestore
      .collection('public_profiles')
      .doc(user.uid)
      .set({
        'uid': user.uid,
        'displayName': user.displayName,
        'photoUrl': user.photoURL,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
  AppUser? _mapUser(User? user) {
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      createdAt: user.metadata.creationTime,
    );
  }

  ApiErrorModel _authError(FirebaseAuthException error) => ApiErrorModel(
    code: error.code,
    message: error.message ?? 'Authentication failed',
  );

  ApiErrorModel _unknownError(Object error) =>
      ApiErrorModel(code: 'unknown', message: error.toString());

  static const ApiErrorModel _notConfigured = ApiErrorModel(
    code: 'not_configured',
    message: 'Firebase is not configured',
  );
}
