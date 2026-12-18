import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/error_localizer.dart';
import '../../../core/routing/main_shell.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../core/widgets/section_header.dart';
import '../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../../features/progress/presentation/cubit/progress_cubit.dart';
import '../../../features/progress/presentation/cubit/progress_state.dart';
import '../../../core/routing/routes.dart';
import '../../../features/quiz/presentation/quiz_home_overview.dart';
import '../../../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const int _totalLessons = 10;
  static const List<(String, IconData, Color)> _algorithms = [
    ('MD5', Icons.fingerprint_rounded, Color(0xFFB45309)),
    ('S-DES', Icons.lock_rounded, Color(0xFF0E7490)),
    ('RSA', Icons.vpn_key_rounded, Color(0xFF4338CA)),
    ('Diffie-Hellman', Icons.swap_horiz_rounded, Color(0xFF047857)),
    ('DES', Icons.lock_outline_rounded, Color(0xFF7C3AED)),
    ('SHA-1', Icons.fingerprint_rounded, Color(0xFFB45309)),
    ('Vigenere', Icons.text_fields_rounded, Color(0xFF0F766E)),
    ('DSS / DSA', Icons.draw_outlined, Color(0xFFBE123C)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = context.watch<AuthCubit>().state;
    final hour = TimeOfDay.now().hour;
    final greeting = hour < 12
        ? l10n.goodMorning
        : hour < 17
        ? l10n.goodAfternoon
        : l10n.goodEvening;

    return AppScaffold(
      appBar: AppTopBar(
        title: 'CryptoLab',
        actions: [
          IconButton(
            tooltip: l10n.profileTitle,
            onPressed: () => context.read<NavCubit>().selectIndex(4),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 52, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '$greeting, ${auth.user?.safeName ?? 'Learner'}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              l10n.homeSubtitle,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            const _ProgressOverview(totalLessons: _totalLessons),
            const SizedBox(height: 12),
            const QuizHomeOverview(),
            const SizedBox(height: 24),
            SectionHeader(
              title: l10n.algorithmsTitle,
              trailing: TextButton(
                onPressed: () => context.read<NavCubit>().selectIndex(1),
                child: Text(l10n.exploreAlgorithms),
              ),
            ),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _algorithms.map((algorithm) {
                final (title, icon, color) = algorithm;
                return SizedBox(
                  width:
                      (MediaQuery.sizeOf(context).width.clamp(320, 780) - 60) /
                      2,
                  child: AppCard(
                    onTap: () => context.read<NavCubit>().selectIndex(1),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(icon, color: color),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            title,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            SectionHeader(title: l10n.quickActions),
            AppCard(
              onTap: () => Navigator.pushNamed(context, Routes.secureDataLab),
              child: Row(
                children: [
                  Icon(Icons.hub_outlined, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Secure Data Lab',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => context.read<NavCubit>().selectIndex(2),
              child: Row(
                children: [
                  Icon(Icons.science_outlined, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.playgroundTitle,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.pushNamed(context, Routes.quizzes),
              child: Row(
                children: [
                  Icon(Icons.quiz_outlined, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.quizzesTitle,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.pushNamed(context, Routes.simulations),
              child: Row(
                children: [
                  Icon(Icons.animation_rounded, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Algorithm simulations',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
            ),
            const SizedBox(height: 10),
            AppCard(
              onTap: () => Navigator.pushNamed(context, Routes.progress),
              child: Row(
                children: [
                  Icon(Icons.insights_outlined, color: context.primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.viewProgress,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SectionHeader(title: l10n.recentActivity),
            const _RecentActivity(),
            const SizedBox(height: 16),
            AppCard(
              color: context.surfaceAltColor,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb_outline, color: context.warningColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.dailyTip,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.dailyTipBody,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressOverview extends StatelessWidget {
  final int totalLessons;

  const _ProgressOverview({required this.totalLessons});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<ProgressCubit, ProgressState>(
      builder: (context, state) {
        final completed = state.completedCount;
        final ratio = state.ratio(totalLessons);
        return AppCard(
          gradient: LinearGradient(
            colors: [
              context.primaryColor,
              context.primaryColor.withValues(alpha: .76),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderColor: Colors.transparent,
          child: Row(
            children: [
              ProgressRing(
                value: ratio,
                size: 76,
                strokeWidth: 7,
                color: Colors.white,
                backgroundColor: Colors.white.withValues(alpha: .25),
                child: Text(
                  '${(ratio * 100).round()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.learningProgress,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.lessonsCompleted(completed, totalLessons),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: .9),
                      ),
                    ),
                    if (state.status == ProgressStatus.loading) ...[
                      const SizedBox(height: 8),
                      const LinearProgressIndicator(minHeight: 3),
                    ],
                    if (state.error != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        localizedError(context, state.error!),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<ProgressCubit, ProgressState>(
      builder: (context, state) {
        final recent =
            state.byLessonId.values.where((item) => item.completed).toList()
              ..sort(
                (a, b) => (b.updatedAt ?? DateTime(0)).compareTo(
                  a.updatedAt ?? DateTime(0),
                ),
              );
        if (recent.isEmpty) {
          return AppCard(
            child: Row(
              children: [
                Icon(Icons.history, color: context.textSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.noActivity,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          );
        }
        return Column(
          children: recent.take(3).map((item) {
            final date = item.updatedAt?.toLocal().toString().split(' ').first;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF10B981),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.algorithmId.toUpperCase(),
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    AppBadge(
                      label: l10n.completed,
                      color: const Color(0xFF10B981),
                    ),
                    if (date != null) ...[
                      const SizedBox(width: 8),
                      Text(date, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
