import '../../../../core/networking/api_result.dart';
import '../entities/app_user.dart';

abstract class AuthRepository {
  bool get isConfigured;

  AppUser? get currentUser;

  Stream<AppUser?> authStateChanges();

  Future<ApiResult<AppUser>> signIn({
    required String email,
    required String password,
  });

  Future<ApiResult<AppUser>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<ApiResult<void>> signOut();

  Future<ApiResult<void>> sendPasswordReset(String email);

  Future<ApiResult<AppUser>> updateProfile({
    String? displayName,
    String? photoUrl,
  });
}
