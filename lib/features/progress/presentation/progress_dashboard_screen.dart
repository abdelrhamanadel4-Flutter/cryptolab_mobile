import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/progress_ring.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../features/learning/domain/entities/localized_text.dart';
import '../../../../features/progress/presentation/cubit/progress_cubit.dart';
import '../../../../features/progress/presentation/cubit/progress_state.dart';
import '../../../../l10n/app_localizations.dart';
import '../../quiz/data/quiz_catalog.dart';
import '../../quiz/domain/entities/quiz_attempt.dart';
import '../../quiz/presentation/cubit/quiz_cubit.dart';
import '../../quiz/presentation/cubit/quiz_state.dart';

class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [BlocProvider(create: (_) => getIt<QuizCubit>()..loadHistory())],
    child: const _ProgressDashboardView(),
  );
}

class _ProgressDashboardView extends StatelessWidget {
  const _ProgressDashboardView();

  static const _lessonCount = 4;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final language = Localizations.localeOf(context).languageCode;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.progressTitle),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<ProgressCubit, ProgressState>(
          builder: (context, progress) => BlocBuilder<QuizCubit, QuizState>(
            builder: (context, quizState) {
              final attempts = quizState.history;
              final average = attempts.isEmpty
                  ? 0
                  : (attempts
                                .map((attempt) => attempt.percentage)
                                .reduce((a, b) => a + b) /
                            attempts.length)
                        .round();
              final lessonRatio = progress.ratio(_lessonCount);
              final activities = <_ActivityEntry>[
                for (final item in progress.byLessonId.values)
                  if (item.completed && item.updatedAt != null)
                    _ActivityEntry(
                      date: item.updatedAt!,
                      title:
                          '${item.algorithmId.toUpperCase()} · ${l10n.completed}',
                      icon: Icons.school_outlined,
                    ),
                for (final attempt in attempts)
                  _ActivityEntry(
                    date: attempt.completedAt,
                    title:
                        '${QuizCatalog.byId(attempt.quizId)?.title ?? attempt.algorithmId} · ${attempt.score}/${attempt.total}',
                    icon: Icons.quiz_outlined,
                  ),
              ]..sort((a, b) => b.date.compareTo(a.date));
              final level = lessonRatio >= .75 && average >= 80
                  ? _text('Advanced learner', 'متعلم متقدم', language)
                  : lessonRatio >= .25 || attempts.isNotEmpty
                  ? _text('Developing learner', 'متعلم نامٍ', language)
                  : _text('Getting started', 'في بداية التعلم', language);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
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
                          value: lessonRatio,
                          size: 76,
                          strokeWidth: 7,
                          color: Colors.white,
                          backgroundColor: Colors.white.withValues(alpha: .25),
                          child: Text(
                            '${(lessonRatio * 100).round()}%',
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
                                level,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                l10n.lessonsCompleted(
                                  progress.completedCount,
                                  _lessonCount,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: l10n.algorithmsCompleted,
                          value:
                              '${progress.completedAlgorithmIds.length}/$_lessonCount',
                          icon: Icons.school_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: l10n.quizzesTaken,
                          value: '${attempts.length}',
                          icon: Icons.quiz_outlined,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: l10n.averageScore,
                          value: '$average%',
                          icon: Icons.analytics_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: l10n.completed,
                          value:
                              '${attempts.map((attempt) => attempt.quizId).toSet().length}/${QuizCatalog.all.length}',
                          icon: Icons.check_circle_outline,
                        ),
                      ),
                    ],
                  ),
                  if (progress.status == ProgressStatus.loading ||
                      quizState.status == QuizStatus.loading) ...[
                    const SizedBox(height: 12),
                    const LinearProgressIndicator(),
                  ],
                  if (progress.error != null || quizState.error != null) ...[
                    const SizedBox(height: 10
                    ),
                    Text(
                      progress.error?.message ?? quizState.error!.message,
                      style: TextStyle(color: context.dangerColor),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: () {
                          context.read<ProgressCubit>().refresh();
                          context.read<QuizCubit>().loadHistory();
                        },
                        icon: const Icon(Icons.refresh),
                        label: Text(l10n.retry),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  SectionHeader(title: l10n.learningProgress),
                  for (final quiz in QuizCatalog.all)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _AlgorithmProgress(
                        title: quiz.title,
                        completed: progress.isCompleted(quiz.algorithmId),
                        bestScore: _bestScore(attempts, quiz.id),
                      ),
                    ),
                  const SizedBox(height: 14),
                  SectionHeader(title: l10n.recentActivity),
                  if (activities.isEmpty)
                    AppCard(child: Text(l10n.noActivity))
                  else
                    for (final activity in activities.take(20))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ActivityCard(activity: activity),
                      ),
                  const SizedBox(height: 14),
                  SectionHeader(title: l10n.quizHistory),
                  if (attempts.isEmpty)
                    AppCard(child: Text(l10n.noQuizHistory))
                  else
                    for (final attempt in attempts.take(20))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _AttemptCard(attempt: attempt),
                      ),
                  if (progress.status == ProgressStatus.unauthenticated ||
                      progress.status == ProgressStatus.unconfigured)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        l10n.signInToTrack,
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  int? _bestScore(List<QuizAttempt> attempts, String quizId) {
    final scores = attempts
        .where((attempt) => attempt.quizId == quizId)
        .map((attempt) => attempt.percentage)
        .toList();
    if (scores.isEmpty) return null;
    return scores.reduce((a, b) => a > b ? a : b);
  }

  String _text(String en, String ar, String language) =>
      LocalizedText(en: en, ar: ar).resolve(language);
}

class _ActivityEntry {
  final DateTime date;
  final String title;
  final IconData icon;

  const _ActivityEntry({
    required this.date,
    required this.title,
    required this.icon,
  });
}

class _ActivityCard extends StatelessWidget {
  final _ActivityEntry activity;

  const _ActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    child: Row(
      children: [
        Icon(activity.icon, color: context.primaryColor),
        const SizedBox(width: 10),
        Expanded(child: Text(activity.title)),
        Text(
          activity.date.toLocal().toString().split('.').first,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ),
  );
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        Icon(icon, color: context.primaryColor),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: Theme.of(context).textTheme.titleMedium),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _AlgorithmProgress extends StatelessWidget {
  final String title;
  final bool completed;
  final int? bestScore;

  const _AlgorithmProgress({
    required this.title,
    required this.completed,
    required this.bestScore,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(title, style: Theme.of(context).textTheme.titleSmall),
            ),
            if (completed)
              Icon(Icons.check_circle, color: context.successColor, size: 19),
            if (bestScore != null) ...[
              const SizedBox(width: 8),
              Text(
                '$bestScore%',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: completed ? 1 : 0, minHeight: 5),
      ],
    ),
  );
}

class _AttemptCard extends StatelessWidget {
  final QuizAttempt attempt;

  const _AttemptCard({required this.attempt});

  @override
  Widget build(BuildContext context) {
    final quiz = QuizCatalog.byId(attempt.quizId);
    final date = attempt.completedAt.millisecondsSinceEpoch == 0
        ? ''
        : attempt.completedAt.toLocal().toString().split('.').first;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.quiz_outlined, color: context.primaryColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quiz?.title ?? attempt.algorithmId.toUpperCase(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (date.isNotEmpty)
                  Text(date, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Text('${attempt.score}/${attempt.total} · ${attempt.percentage}%'),
        ],
      ),
    );
  }
}
