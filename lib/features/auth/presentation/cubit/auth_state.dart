import '../../../../core/networking/api_error_model.dart';
import '../../domain/entities/app_user.dart';

enum AuthStatus { unknown, authenticated, unauthenticated, unconfigured }

class AuthState {
  final AuthStatus status;
  final AppUser? user;
  final bool isLoading;
  final ApiErrorModel? error;

  const AuthState({
    required this.status,
    this.user,
    this.isLoading = false,
    this.error,
  });

  const AuthState.initial()
    : status = AuthStatus.unknown,
      user = null,
      isLoading = false,
      error = null;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;

  bool get isConfigured => status != AuthStatus.unconfigured;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    bool clearUser = false,
    bool? isLoading,
    ApiErrorModel? error,
    bool clearError = false,
  }) => AuthState(
    status: status ?? this.status,
    user: clearUser ? null : (user ?? this.user),
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : (error ?? this.error),
  );
}
