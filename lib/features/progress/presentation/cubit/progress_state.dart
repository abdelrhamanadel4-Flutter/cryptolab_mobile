import '../../../../core/networking/api_error_model.dart';
import '../../domain/entities/lesson_progress.dart';

enum ProgressStatus {
  idle,
  loading,
  ready,
  unauthenticated,
  unconfigured,
  error,
}

class ProgressState {
  final ProgressStatus status;
  final Map<String, LessonProgress> byLessonId;
  final ApiErrorModel? error;
  final bool isSaving;

  const ProgressState({
    required this.status,
    this.byLessonId = const {},
    this.error,
    this.isSaving = false,
  });

  const ProgressState.initial()
    : status = ProgressStatus.idle,
      byLessonId = const {},
      error = null,
      isSaving = false;

  int get completedCount =>
      byLessonId.values.where((item) => item.completed).length;

  Set<String> get completedLessonIds => byLessonId.values
      .where((item) => item.completed)
      .map((item) => item.lessonId)
      .toSet();

  Set<String> get completedAlgorithmIds => byLessonId.values
      .where((item) => item.completed)
      .map((item) => item.algorithmId)
      .toSet();

  bool isCompleted(String lessonId) =>
      byLessonId[lessonId]?.completed ?? false;

  bool isAlgorithmCompleted(String algorithmId) =>
      completedAlgorithmIds.contains(algorithmId);

  double ratio(int totalLessons) {
    if (totalLessons <= 0) return 0;
    return (completedCount / totalLessons).clamp(0.0, 1.0);
  }

  ProgressState copyWith({
    ProgressStatus? status,
    Map<String, LessonProgress>? byLessonId,
    ApiErrorModel? error,
    bool clearError = false,
    bool? isSaving,
  }) => ProgressState(
    status: status ?? this.status,
    byLessonId: byLessonId ?? this.byLessonId,
    error: clearError ? null : (error ?? this.error),
    isSaving: isSaving ?? this.isSaving,
  );
}
