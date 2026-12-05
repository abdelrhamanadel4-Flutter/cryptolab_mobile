import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/error_localizer.dart';
import '../../../../core/helpers/validators.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../l10n/app_localizations.dart';
import 'cubit/auth_cubit.dart';
import 'cubit/auth_state.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_formKey.currentState!.validate()) return;
    final sent = await context.read<AuthCubit>().sendPasswordReset(
      _emailController.text.trim(),
    );
    if (mounted && sent) setState(() => _sent = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: const AppTopBar(title: 'Forgot password'),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              const Icon(Icons.lock_reset, size: 64, color: Color(0xFF4F46E5)),
              const SizedBox(height: 16),
              Text(
                l10n.forgotPassword,
                style: Theme.of(context).textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(l10n.forgotPasswordSubtitle, textAlign: TextAlign.center),
              const SizedBox(height: 32),
              CustomTextFormField(
                controller: _emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) => AppValidators.email(value, l10n),
              ),
              const SizedBox(height: 20),
              BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (state.error != null)
                      Text(
                        localizedError(context, state.error!),
                        style: TextStyle(color: context.dangerColor),
                        textAlign: TextAlign.center,
                      ),
                    if (_sent)
                      const Text(
                        'Password reset link sent. Check your email.',
                        textAlign: TextAlign.center,
                      ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'Send reset link',
                      isLoading: state.isLoading,
                      onPressed: state.isLoading ? null : _send,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to sign in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
