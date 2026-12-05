import 'quiz_question.dart';

class QuizDefinition {
  final String id;
  final String algorithmId;
  final String title;
  final String subtitle;
  final List<QuizQuestion> questions;

  const QuizDefinition({
    required this.id,
    required this.algorithmId,
    required this.title,
    required this.subtitle,
    required this.questions,
  });
}
