import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/routing/routes.dart';
import '../../../core/widgets/primary_button.dart';
import 'cubit/auth_cubit.dart';
import 'cubit/auth_state.dart';

class AuthGateScreen extends StatelessWidget {
  final Widget child;
  final bool requireLogin;

  const AuthGateScreen({
    super.key,
    required this.child,
    required this.requireLogin,
  });

  @override
  Widget build(BuildContext context) {
    final state = context.select<AuthCubit, AuthState>((cubit) => cubit.state);
    switch (state.status) {
      case AuthStatus.authenticated:
        return child;
      case AuthStatus.unconfigured:
        return _Prompt(
          message: 'Firebase is not configured for this build.',
          primaryLabel: 'Firebase setup',
          onPrimary: () => Navigator.pushNamed(context, Routes.setup),
          secondaryLabel: 'Continue as guest',
          onSecondary: () => Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.main,
            (_) => false,
          ),
        );
      case AuthStatus.unauthenticated:
        if (!requireLogin) return child;
        return _Prompt(
          message: 'Sign in to use your account features.',
          primaryLabel: 'Sign in',
          onPrimary: () => Navigator.pushNamed(context, Routes.login),
          secondaryLabel: 'Continue as guest',
          onSecondary: () => Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.main,
            (_) => false,
          ),
        );
      case AuthStatus.unknown:
        if (state.error != null) {
          return _Prompt(
            message: state.error!.message,
            primaryLabel: 'Retry',
            onPrimary: () => context.read<AuthCubit>().clearError(),
          );
        }
        return const Center(child: CircularProgressIndicator());
    }
  }
}

class _Prompt extends StatelessWidget {
  final String message;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  const _Prompt({
    required this.message,
    required this.primaryLabel,
    required this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          PrimaryButton(label: primaryLabel, onPressed: onPrimary),
          if (secondaryLabel != null) ...[
            const SizedBox(height: 8),
            TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
          ],
        ],
      ),
    ),
  );
}
