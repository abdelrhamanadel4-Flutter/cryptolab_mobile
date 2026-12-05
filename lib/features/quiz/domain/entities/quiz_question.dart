import '../../../learning/domain/entities/localized_text.dart';

class QuizQuestion {
  final String id;
  final LocalizedText prompt;
  final List<LocalizedText> choices;
  final int correctIndex;
  final LocalizedText explanation;

  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.choices,
    required this.correctIndex,
    required this.explanation,
  });
}
