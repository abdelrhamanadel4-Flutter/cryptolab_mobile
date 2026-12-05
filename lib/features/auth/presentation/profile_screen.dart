import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/app_locale_cubit.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_theme_cubit.dart';
import '../../../../core/theming/app_theme_enum.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/primary_button.dart';
import 'cubit/auth_cubit.dart';
import 'cubit/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final user = state.user;
        final locale = context.watch<AppLocaleCubit>().state;
        final isArabic = locale.languageCode == 'ar';
        final isDark =
            context.watch<AppThemeCubit>().state == AppThemeEnum.dark;
        return AppScaffold(
          appBar: AppTopBar(title: isArabic ? 'الملف الشخصي' : 'Profile'),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: user?.photoUrl == null
                      ? null
                      : NetworkImage(user!.photoUrl!),
                  child: user?.photoUrl == null
                      ? const Icon(Icons.person, size: 40)
                      : null,
                ),
                const SizedBox(height: 16),
                Text(user?.safeName ?? 'Learner', textAlign: TextAlign.center),
                Text(user?.email ?? '', textAlign: TextAlign.center),
                const SizedBox(height: 24),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        isArabic ? 'المظهر واللغة' : 'Appearance & language',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        value: isDark,
                        title: Text(isArabic ? 'الوضع الداكن' : 'Dark mode'),
                        secondary: Icon(
                          isDark ? Icons.dark_mode : Icons.light_mode,
                        ),
                        onChanged: (enabled) =>
                            context.read<AppThemeCubit>().changeTheme(
                              enabled ? AppThemeEnum.dark : AppThemeEnum.light,
                            ),
                      ),
                      const Divider(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.language_rounded),
                        title: Text(isArabic ? 'اللغة' : 'Language'),
                      ),
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment<String>(
                            value: 'en',
                            label: Text('English'),
                          ),
                          ButtonSegment<String>(
                            value: 'ar',
                            label: Text('العربية'),
                          ),
                        ],
                        selected: {locale.languageCode},
                        onSelectionChanged: (selection) => context
                            .read<AppLocaleCubit>()
                            .changeLocale(Locale(selection.first)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: isArabic ? 'تعديل الملف الشخصي' : 'Edit profile',
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.editProfile),
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: isArabic ? 'تسجيل الخروج' : 'Sign out',
                  isLoading: state.isLoading,
                  onPressed: state.isLoading
                      ? null
                      : () => context.read<AuthCubit>().signOut(),
                ),
                if (state.error case final error?) ...[
                  const SizedBox(height: 12),
                  Text(error.message, textAlign: TextAlign.center),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _photoController;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthCubit>().state.user;
    _nameController = TextEditingController(text: user?.displayName ?? '');
    _photoController = TextEditingController(text: user?.photoUrl ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppTopBar(title: 'Edit profile'),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Display name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter your name'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _photoController,
                decoration: const InputDecoration(labelText: 'Photo URL'),
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 24),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state.isAuthenticated &&
                      !state.isLoading &&
                      state.error == null) {
                    Navigator.pop(context);
                  }
                },
                builder: (context, state) => PrimaryButton(
                  label: 'Save changes',
                  isLoading: state.isLoading,
                  onPressed: state.isLoading
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthCubit>().updateProfile(
                              displayName: _nameController.text.trim(),
                              photoUrl: _photoController.text.trim(),
                            );
                          }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
