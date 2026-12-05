import 'dart:async';

import 'package:cryptolab_mobile/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repo/auth_repository.dart';
import '../../domain/use_cases/register_use_case.dart';
import '../../domain/use_cases/send_password_reset_use_case.dart';
import '../../domain/use_cases/sign_in_use_case.dart';
import '../../domain/use_cases/sign_out_use_case.dart';
import '../../domain/use_cases/update_profile_use_case.dart';
import 'auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  final SignInUseCase _signInUseCase;
  final RegisterUseCase _registerUseCase;
  final SignOutUseCase _signOutUseCase;
  final SendPasswordResetUseCase _sendPasswordResetUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;

  StreamSubscription<dynamic>? _subscription;

  AuthCubit(
    this._repository,
    this._signInUseCase,
    this._registerUseCase,
    this._signOutUseCase,
    this._sendPasswordResetUseCase,
    this._updateProfileUseCase,
  ) : super(const AuthState.initial()) {
    _bind();
  }

  bool get isFirebaseConfigured => _repository.isConfigured;

  void _bind() {
    if (!_repository.isConfigured) {
      emit(
        state.copyWith(
          status: AuthStatus.unconfigured,
          clearUser: true,
          isLoading: false,
        ),
      );
      return;
    }

    _subscription = _repository.authStateChanges().listen(
      (user) {
        if (user != null) {
          emit(
            state.copyWith(
              status: AuthStatus.authenticated,
              user: user,
              isLoading: false,
              clearError: true,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: AuthStatus.unauthenticated,
              clearUser: true,
              isLoading: false,
            ),
          );
        }
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            status: AuthStatus.unauthenticated,
            clearUser: true,
            isLoading: false,
          ),
        );
      },
    );
  }

  Future<bool> signIn({required String email, required String password}) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _signInUseCase.invoke(email: email, password: password);
    var success = false;
    result.when(
      success: (user) {
        success = true;
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            isLoading: false,
            clearError: true,
          ),
        );
      },
      failure: (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
    );
    return success;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _registerUseCase.invoke(
      name: name,
      email: email,
      password: password,
    );
    var success = false;
    result.when(
      success: (user) {
        success = true;
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            isLoading: false,
            clearError: true,
          ),
        );
      },
      failure: (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
    );
    return success;
  }

  Future<bool> sendPasswordReset(String email) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _sendPasswordResetUseCase.invoke(email);
    var success = false;
    result.when(
      success: (_) {
        success = true;
        emit(state.copyWith(isLoading: false, clearError: true));
      },
      failure: (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
    );
    return success;
  }

  Future<bool> updateProfile({String? displayName, String? photoUrl}) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _updateProfileUseCase.invoke(
      displayName: displayName,
      photoUrl: photoUrl,
    );
    var success = false;
    result.when(
      success: (user) {
        success = true;
        emit(
          state.copyWith(
            user: user,
            isLoading: false,
            clearError: true,
          ),
        );
      },
      failure: (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
    );
    return success;
  }

  Future<void> signOut() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _signOutUseCase.invoke();
    result.when(
      success: (_) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
          isLoading: false,
        ),
      ),
      failure: (error) => emit(state.copyWith(isLoading: false, error: error)),
    );
  }

  void clearError() {
    if (state.error != null) emit(state.copyWith(clearError: true));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
