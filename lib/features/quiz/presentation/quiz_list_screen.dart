import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../data/quiz_catalog.dart';
import '../domain/entities/quiz_attempt.dart';
import 'cubit/quiz_cubit.dart';
import 'cubit/quiz_state.dart';

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QuizCubit>()..loadHistory(),
    child: const _QuizListView(),
  );
}

class _QuizListView extends StatelessWidget {
  const _QuizListView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.quizzesTitle),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.quizzesSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            for (final quiz in QuizCatalog.all)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: BlocBuilder<QuizCubit, QuizState>(
                  builder: (context, state) {
                    final attempts = state.history
                        .where((attempt) => attempt.quizId == quiz.id)
                        .toList();
                    final best = attempts.isEmpty
                        ? null
                        : attempts
                              .map((attempt) => attempt.percentage)
                              .reduce((a, b) => a > b ? a : b);
                    return AppCard(
                      onTap: () async {
                        await Navigator.pushNamed(
                          context,
                          Routes.quiz,
                          arguments: quiz.id,
                        );
                        if (context.mounted) {
                          context.read<QuizCubit>().loadHistory();
                        }
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: context.primaryColor.withValues(
                              alpha: .12,
                            ),
                            child: Icon(
                              _iconFor(quiz.algorithmId),
                              color: context.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  quiz.title,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${quiz.questions.length} ${l10n.questionsCount} · ${quiz.subtitle}',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                if (best != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    '${l10n.bestScore}: $best%',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium,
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
                ),
              ),
            BlocBuilder<QuizCubit, QuizState>(
              builder: (context, state) {
                if (state.status == QuizStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.error != null && state.history.isEmpty) {
                  return Text(
                    state.error!.message,
                    textAlign: TextAlign.center,
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconFor(String id) => switch (id) {
    'md5' => Icons.fingerprint_rounded,
    's-des' => Icons.lock_outline_rounded,
    'rsa' => Icons.key_rounded,
    _ => Icons.swap_horiz_rounded,
  };
}

String quizAttemptLabel(QuizAttempt attempt) =>
    '${attempt.score}/${attempt.total} (${attempt.percentage}%)';
