import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/primary_button.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppTopBar(title: 'Setup', showBack: false),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Icon(
              Icons.cloud_off_rounded,
              size: 80,
              color: context.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'This build does not include Firebase configuration',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'The learning content and playground still work, but accounts, '
              'forum, chat and quizzes need Firebase.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Configure Firebase',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Run: flutterfire configure')),
                );
              },
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Continue as guest',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/main',
                (_) => false,
              ),
              backgroundColor: Theme.of(
                context,
              ).primaryColor.withValues(alpha: .1),
              foregroundColor: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 32),
            Text(
              'Need help?',
              style: Theme.of(context).textTheme.titleSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '1. Create a Firebase project in the Firebase console',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '2. Enable Email/Password authentication',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '3. Run flutterfire configure',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
