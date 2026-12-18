import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_color.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../features/learning/domain/entities/lesson_catalog.dart';
import '../../../../features/learning/domain/use_cases/get_lesson_catalog_use_case.dart';
import '../../../../features/progress/presentation/cubit/progress_cubit.dart';
import '../../../../features/progress/presentation/cubit/progress_state.dart';
import '../../../../l10n/app_localizations.dart';
import 'cubit/lesson_catalog_cubit.dart';
import 'cubit/lesson_catalog_state.dart';

class LessonListScreen extends StatelessWidget {
  const LessonListScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => LessonCatalogCubit(getIt<GetLessonCatalogUseCase>())..load(),
    child: const _LessonListView(),
  );
}

class _LessonListView extends StatelessWidget {
  const _LessonListView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppTopBar(title: l10n.learnTitle),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<LessonCatalogCubit, LessonCatalogState>(
          builder: (context, state) {
            if (state.status == LessonCatalogStatus.loading ||
                state.status == LessonCatalogStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.error != null) {
              return _CatalogError(message: state.error!.message);
            }
            final catalog = state.catalog;
            if (catalog == null || catalog.algorithms.isEmpty) {
              return Center(child: Text(l10n.lessonNoContent));
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 600 ? 3 : 2;
                final cardWidth =
                    (constraints.maxWidth - (columns - 1) * 12) / columns;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.algorithmsTitle,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.learnSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (
                          var index = 0;
                          index < catalog.algorithms.length;
                          index++
                        )
                          SizedBox(
                            width: cardWidth,
                            child: _LessonCard(catalog: catalog, index: index),
                          ),
                      ],
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final LessonCatalog catalog;
  final int index;

  const _LessonCard({required this.catalog, required this.index});

  static const Map<String, (IconData, Color)> _styles = {
    'md5': (Icons.fingerprint_rounded, Color(0xFFB45309)),
    's-des': (Icons.lock_rounded, Color(0xFF0E7490)),
    'rsa': (Icons.vpn_key_rounded, Color(0xFF4338CA)),
    'diffie-hellman': (Icons.swap_horiz_rounded, Color(0xFF047857)),
    'des': (Icons.lock_outline_rounded, Color(0xFF7C3AED)),
    'sha-1': (Icons.fingerprint_rounded, Color(0xFFB45309)),
    'vigenere': (Icons.text_fields_rounded, Color(0xFF0F766E)),
    'dss': (Icons.draw_outlined, Color(0xFFBE123C)),
    'pipeline': (Icons.account_tree_outlined, Color(0xFF4338CA)),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lesson = catalog.algorithms[index];
    final (icon, color) =
        _styles[lesson.id] ?? (Icons.menu_book, context.primaryColor);
    final language = Localizations.localeOf(context).languageCode;
    return BlocBuilder<ProgressCubit, ProgressState>(
      builder: (context, progress) {
        final completed = progress.isCompleted(lesson.id);
        return AppCard(
          onTap: () => Navigator.pushNamed(
            context,
            Routes.lesson,
            arguments: {'catalog': catalog, 'index': index},
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 28),
                  const Spacer(),
                  if (completed)
                    const Icon(Icons.check_circle, color: Color(0xFF10B981)),
                ],
              ),
              const SizedBox(height: 12),
              Text(lesson.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                lesson.tagline.resolve(language),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              AppBadge(
                label: completed ? l10n.completed : lesson.difficulty,
                color: completed ? const Color(0xFF10B981) : color,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CatalogError extends StatelessWidget {
  final String message;

  const _CatalogError({required this.message});

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.menu_book_outlined, size: 42),
        const SizedBox(height: 12),
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => context.read<LessonCatalogCubit>().load(),
          icon: const Icon(Icons.refresh),
          label: Text(AppLocalizations.of(context)!.retry),
        ),
      ],
    ),
  );
}
