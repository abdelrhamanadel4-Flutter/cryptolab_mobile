import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cryptolab_mobile/l10n/app_localizations.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await SharedPrefHelper.setBool(SharedPrefHelper.onboardingKey, true);
    if (mounted) Navigator.pushReplacementNamed(context, Routes.login);
  }

  void _continue(int pageCount) {
    if (_page + 1 == pageCount) {
      _finishOnboarding();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pages = [
      {
        'title': l10n.onboardingTitle1,
        'body': l10n.onboardingBody1,
        'icon': Icons.science_rounded,
      },
      {
        'title': l10n.onboardingTitle2,
        'body': l10n.onboardingBody2,
        'icon': Icons.lock_rounded,
      },
      {
        'title': l10n.onboardingTitle3,
        'body': l10n.onboardingBody3,
        'icon': Icons.trending_up_rounded,
      },
    ];
    return AppScaffold(
      appBar: AppTopBar(
        title: 'CryptoLab',
        showBack: false,
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushReplacementNamed(context, Routes.login),
            child: Text(l10n.skip),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (page) => setState(() => _page = page),
              itemBuilder: (context, index) =>
                  _buildPage(context, pages[index]),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                Text('${_page + 1} / ${pages.length}'),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Continue',
                  onPressed: () => _continue(pages.length),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(BuildContext context, Map<String, Object> page) => Padding(
    padding: EdgeInsets.all(24.w),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          page['icon']! as IconData,
          size: 80,
          color: const Color(0xFF4F46E5),
        ),
        const SizedBox(height: 24),
        Text(
          page['title']! as String,
          style: Theme.of(context).textTheme.displayMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          page['body']! as String,
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
