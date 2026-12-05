class LessonProgress {
  final String lessonId;
  final String algorithmId;
  final bool completed;
  final DateTime? updatedAt;

  const LessonProgress({
    required this.lessonId,
    required this.algorithmId,
    required this.completed,
    this.updatedAt,
  });

  LessonProgress copyWith({bool? completed, DateTime? updatedAt}) =>
      LessonProgress(
        lessonId: lessonId,
        algorithmId: algorithmId,
        completed: completed ?? this.completed,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
