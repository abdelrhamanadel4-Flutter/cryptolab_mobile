import 'package:injectable/injectable.dart';

import 'package:cryptolab_mobile/core/networking/api_result.dart';
import 'package:cryptolab_mobile/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:cryptolab_mobile/features/auth/domain/entities/app_user.dart';
import 'package:cryptolab_mobile/features/auth/domain/repo/auth_repository.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;

  AuthRepositoryImpl(this._remote);

  @override
  bool get isConfigured => _remote.isConfigured;

  @override
  AppUser? get currentUser => _remote.currentUser;

  @override
  Stream<AppUser?> authStateChanges() => _remote.authStateChanges();

  @override
  Future<ApiResult<AppUser>> signIn({
    required String email,
    required String password,
  }) => _remote.signIn(email: email, password: password);

  @override
  Future<ApiResult<AppUser>> register({
    required String name,
    required String email,
    required String password,
  }) => _remote.register(name: name, email: email, password: password);

  @override
  Future<ApiResult<void>> signOut() => _remote.signOut();

  @override
  Future<ApiResult<void>> sendPasswordReset(String email) =>
      _remote.sendPasswordReset(email);

  @override
  Future<ApiResult<AppUser>> updateProfile({
    String? displayName,
    String? photoUrl,
  }) => _remote.updateProfile(displayName: displayName, photoUrl: photoUrl);
}
