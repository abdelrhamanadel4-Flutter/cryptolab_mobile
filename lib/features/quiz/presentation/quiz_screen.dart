import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/theming/app_color.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/entities/quiz_attempt.dart';
import '../domain/entities/quiz_definition.dart';
import '../domain/entities/quiz_question.dart';
import 'cubit/quiz_cubit.dart';
import 'cubit/quiz_state.dart';

class QuizScreen extends StatelessWidget {
  final String quizId;

  const QuizScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QuizCubit>()..start(quizId),
    child: const _QuizView(),
  );
}

class _QuizView extends StatelessWidget {
  const _QuizView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final language = Localizations.localeOf(context).languageCode;
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final quiz = state.quiz;
        if (quiz == null) {
          return AppScaffold(
            appBar: AppTopBar(title: l10n.quizzesTitle),
            body: Center(child: Text(state.error?.message ?? l10n.noQuizzes)),
          );
        }
        if (state.attempt != null && state.status == QuizStatus.completed) {
          return _QuizResults(
            quiz: quiz,
            attempt: state.attempt!,
            state: state,
          );
        }
        final question = quiz.questions[state.questionIndex];
        final selected = state.answers[state.questionIndex];
        final progress = (state.questionIndex + 1) / quiz.questions.length;
        final allAnswered = state.answers.length == quiz.questions.length;
        return AppScaffold(
          appBar: AppTopBar(title: quiz.title),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${state.questionIndex + 1}/${quiz.questions.length}',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  quiz.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  question.prompt.resolve(language),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 18),
                for (var i = 0; i < question.choices.length; i++) ...[
                  _AnswerChoice(
                    label: question.choices[i].resolve(language),
                    index: i,
                    selected: selected == i,
                    onTap: () => context.read<QuizCubit>().selectAnswer(i),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (var i = 0; i < quiz.questions.length; i++)
                      ChoiceChip(
                        label: Text('${i + 1}'),
                        selected: i == state.questionIndex,
                        avatar: state.answers.containsKey(i)
                            ? const Icon(Icons.check, size: 15)
                            : null,
                        onSelected: (_) =>
                            context.read<QuizCubit>().goToQuestion(i),
                      ),
                  ],
                ),
                if (state.error != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    state.error!.message,
                    style: TextStyle(color: context.dangerColor),
                  ),
                ],
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: state.questionIndex == 0
                            ? null
                            : () => context.read<QuizCubit>().goToQuestion(
                                state.questionIndex - 1,
                              ),
                        icon: const Icon(Icons.chevron_left),
                        label: Text(l10n.previous),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: state.questionIndex == quiz.questions.length - 1
                          ? PrimaryButton(
                              label: l10n.finishQuiz,
                              isLoading: state.status == QuizStatus.saving,
                              onPressed:
                                  allAnswered &&
                                      state.status != QuizStatus.saving
                                  ? () => context.read<QuizCubit>().submit()
                                  : null,
                            )
                          : FilledButton.icon(
                              onPressed: selected == null
                                  ? null
                                  : () => context
                                        .read<QuizCubit>()
                                        .goToQuestion(state.questionIndex + 1),
                              icon: const Icon(Icons.chevron_right),
                              label: Text(l10n.nextQuestion),
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AnswerChoice extends StatelessWidget {
  final String label;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  const _AnswerChoice({
    required this.label,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    onTap: onTap,
    borderColor: selected ? context.primaryColor : null,
    color: selected ? context.primaryColor.withValues(alpha: .08) : null,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    child: Row(
      children: [
        CircleAvatar(radius: 14, child: Text(String.fromCharCode(65 + index))),
        const SizedBox(width: 12),
        Expanded(child: Text(label)),
        if (selected) Icon(Icons.check_circle, color: context.primaryColor),
      ],
    ),
  );
}

class _QuizResults extends StatelessWidget {
  final QuizDefinition quiz;
  final QuizAttempt attempt;
  final QuizState state;

  const _QuizResults({
    required this.quiz,
    required this.attempt,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final language = Localizations.localeOf(context).languageCode;
    final passed = attempt.percentage >= 80;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.quizResults),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              child: Column(
                children: [
                  ProgressRing(
                    value: attempt.percentage / 100,
                    size: 112,
                    strokeWidth: 9,
                    child: Text(
                      '${attempt.percentage}%',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    passed ? l10n.excellent : l10n.keepLearning,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text('${l10n.yourScore}: ${attempt.score}/${attempt.total}'),
                  if (state.error == null) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.resultsSaved,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ] else ...[
                    const SizedBox(height: 4),
                    Text(
                      state.error!.message,
                      style: TextStyle(color: context.dangerColor),
                    ),
                    TextButton(
                      onPressed: context.read<QuizCubit>().retrySaving,
                      child: Text(l10n.retry),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.answerExplanation,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < quiz.questions.length; i++)
              _ReviewQuestion(
                question: quiz.questions[i],
                selectedIndex: attempt.selectedAnswers[i],
                correctIndex: attempt.correctAnswers[i],
                number: i + 1,
                language: language,
              ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => context.read<QuizCubit>().start(quiz.id),
              icon: const Icon(Icons.replay_rounded),
              label: Text(l10n.retake),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.backToQuizzes),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewQuestion extends StatelessWidget {
  final QuizQuestion question;
  final int? selectedIndex;
  final int correctIndex;
  final int number;
  final String language;

  const _ReviewQuestion({
    required this.question,
    required this.selectedIndex,
    required this.correctIndex,
    required this.number,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCorrect = selectedIndex == correctIndex;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$number. ${question.prompt.resolve(language)}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? context.successColor : context.dangerColor,
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              '${isCorrect ? l10n.correct : l10n.incorrect}: ${selectedIndex == null ? '—' : question.choices[selectedIndex!].resolve(language)}',
            ),
            if (!isCorrect)
              Text(
                '${l10n.correctAnswer}: ${question.choices[correctIndex].resolve(language)}',
              ),
            const SizedBox(height: 6),
            Text(
              question.explanation.resolve(language),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
