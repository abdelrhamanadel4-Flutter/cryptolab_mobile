class QuizAttempt {
  final String id;
  final String quizId;
  final String algorithmId;
  final int score;
  final int total;
  final List<int?> selectedAnswers;
  final List<int> correctAnswers;
  final DateTime completedAt;

  const QuizAttempt({
    this.id = '',
    required this.quizId,
    required this.algorithmId,
    required this.score,
    required this.total,
    required this.selectedAnswers,
    required this.correctAnswers,
    required this.completedAt,
  });

  int get percentage => total == 0 ? 0 : (score * 100 / total).round();

  QuizAttempt withId(String value) => QuizAttempt(
    id: value,
    quizId: quizId,
    algorithmId: algorithmId,
    score: score,
    total: total,
    selectedAnswers: selectedAnswers,
    correctAnswers: correctAnswers,
    completedAt: completedAt,
  );
}
