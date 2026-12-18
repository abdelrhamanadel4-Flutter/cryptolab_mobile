import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/mono_block.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/security_notice.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../features/learning/domain/entities/lesson.dart';
import '../../../../features/learning/domain/entities/localized_text.dart';
import '../../../../features/progress/presentation/cubit/progress_cubit.dart';
import '../../../../features/progress/presentation/cubit/progress_state.dart';
import '../../../../core/routing/routes.dart';
import '../../../../l10n/app_localizations.dart';

class LessonDetailsScreen extends StatefulWidget {
  final List<Lesson> lessons;
  final int initialIndex;

  const LessonDetailsScreen({
    super.key,
    required this.lessons,
    required this.initialIndex,
  });

  @override
  State<LessonDetailsScreen> createState() => _LessonDetailsScreenState();
}

class _LessonDetailsScreenState extends State<LessonDetailsScreen> {
  late int _index;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.lessons.length - 1);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _move(int offset) {
    setState(() => _index += offset);
    _scrollController.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lessons[_index];
    final l10n = AppLocalizations.of(context)!;
    final language = Localizations.localeOf(context).languageCode;
    return AppScaffold(
      appBar: AppTopBar(title: lesson.name),
      scroll: false,
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AppBadge(label: lesson.category, color: context.primaryColor),
                const SizedBox(width: 8),
                AppBadge(label: lesson.difficulty, color: context.accentColor),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              lesson.tagline.resolve(language),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            _Section(
              title: l10n.lessonDefinition,
              child: Text(lesson.overview.resolve(language)),
            ),
            _Section(
              title: l10n.lessonProblem,
              child: Text(lesson.problem.resolve(language)),
            ),
            _Section(
              title: l10n.howItWorks,
              child: Text(lesson.howItWorks.resolve(language)),
            ),
            if (lesson.formulas.isNotEmpty)
              _Section(
                title: l10n.lessonFormulas,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: lesson.formulas
                      .map(
                        (formula) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: MonoBlock(
                            value: formula.resolve(language),
                            copyable: false,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            _Section(
              title: l10n.lessonSteps,
              child: Column(
                children: [
                  for (var i = 0; i < lesson.steps.length; i++) ...[
                    if (i > 0) const SizedBox(height: 12),
                    _StepCard(
                      number: i + 1,
                      title: lesson.steps[i].title.resolve(language),
                      body: lesson.steps[i].body.resolve(language),
                    ),
                  ],
                ],
              ),
            ),
            _Section(
              title: l10n.inputs,
              child: _LocalizedList(items: lesson.inputs, language: language),
            ),
            _Section(
              title: l10n.outputs,
              child: _LocalizedList(items: lesson.outputs, language: language),
            ),
            _Section(
              title: l10n.lessonExample,
              child: MonoBlock(
                value: lesson.example.resolve(language),
                title: lesson.name,
                copyable: false,
              ),
            ),
            _Section(
              title: l10n.lessonAdvantages,
              child: _LocalizedList(
                items: lesson.advantages,
                language: language,
              ),
            ),
            _Section(
              title: l10n.realWorld,
              child: Text(lesson.realWorld.resolve(language)),
            ),
            _Section(
              title: l10n.limitations,
              child: Text(lesson.limitations.resolve(language)),
            ),
            const SizedBox(height: 8),
            SecurityNotice(
              message: lesson.warning.resolve(language),
              title: l10n.lessonImportantNote,
              tone: NoticeTone.warning,
            ),
            const SizedBox(height: 12),
            if (lesson.quizId.isNotEmpty)
              OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(
                  context,
                  Routes.quiz,
                  arguments: lesson.quizId,
                ),
                icon: const Icon(Icons.quiz_outlined),
                label: Text(l10n.takeQuiz),
              ),
            const SizedBox(height: 20),
            BlocBuilder<ProgressCubit, ProgressState>(
              builder: (context, state) {
                final completed = state.isCompleted(lesson.id);
                return PrimaryButton(
                  label: completed ? l10n.lessonCompleted : l10n.markComplete,
                  icon: completed ? Icons.check_circle_outline : Icons.check,
                  isLoading: state.isSaving,
                  onPressed: completed || state.isSaving
                      ? null
                      : () async {
                          final saved = await context
                              .read<ProgressCubit>()
                              .setCompleted(
                                lessonId: lesson.id,
                                algorithmId: lesson.id,
                                completed: true,
                              );
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                saved
                                    ? l10n.progressSaved
                                    : l10n.signInToSaveProgress,
                              ),
                            ),
                          );
                        },
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _index > 0 ? () => _move(-1) : null,
                    icon: const Icon(Icons.chevron_left),
                    label: Text(l10n.previousLesson),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _index < widget.lessons.length - 1
                        ? () => _move(1)
                        : null,
                    icon: const Icon(Icons.chevron_right),
                    label: Text(l10n.nextLesson),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Center(child: Text('${_index + 1} / ${widget.lessons.length}')),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: title),
        AppCard(child: child),
      ],
    ),
  );
}

class _StepCard extends StatelessWidget {
  final int number;
  final String title;
  final String body;

  const _StepCard({
    required this.number,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(radius: 14, child: Text('$number')),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 6),
              Text(body, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    ),
  );
}

class _LocalizedList extends StatelessWidget {
  final List<LocalizedText> items;
  final String language;

  const _LocalizedList({required this.items, required this.language});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final item in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('-  '),
              Expanded(child: Text(item.resolve(language))),
            ],
          ),
        ),
    ],
  );
}
