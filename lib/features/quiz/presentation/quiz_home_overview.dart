import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/quiz_cubit.dart';
import 'cubit/quiz_state.dart';

class QuizHomeOverview extends StatelessWidget {
  const QuizHomeOverview({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QuizCubit>()..loadHistory(),
    child: const _QuizHomeOverviewView(),
  );
}

class _QuizHomeOverviewView extends StatelessWidget {
  const _QuizHomeOverviewView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final attempts = state.history;
        final average = attempts.isEmpty
            ? 0
            : (attempts
                          .map((attempt) => attempt.percentage)
                          .reduce((a, b) => a + b) /
                      attempts.length)
                  .round();
        return AppCard(
          onTap: () => Navigator.pushNamed(context, Routes.quizzes),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: context.primaryColor.withValues(alpha: .12),
                child: Icon(Icons.quiz_outlined, color: context.primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.quizzesTitle,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${l10n.quizzesTaken}: ${attempts.length} · ${l10n.averageScore}: $average%',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (state.status == QuizStatus.loading) ...[
                      const SizedBox(height: 8),
                      const LinearProgressIndicator(minHeight: 3),
                    ],
                    if (state.error != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        state.error!.message,
                        style: TextStyle(color: context.dangerColor),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        );
      },
    );
  }
}
