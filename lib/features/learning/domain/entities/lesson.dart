import 'localized_text.dart';

class LessonStep {
  final LocalizedText title;
  final LocalizedText body;

  const LessonStep({required this.title, required this.body});
}

class Lesson {
  final String id;
  final String name;
  final String category;
  final String difficulty;
  final String quizId;
  final LocalizedText tagline;
  final LocalizedText overview;
  final LocalizedText problem;
  final LocalizedText howItWorks;
  final List<LessonStep> steps;
  final List<LocalizedText> formulas;
  final List<LocalizedText> advantages;
  final List<LocalizedText> inputs;
  final List<LocalizedText> outputs;
  final LocalizedText example;
  final LocalizedText warning;
  final LocalizedText realWorld;
  final LocalizedText limitations;

  const Lesson({
    required this.id,
    required this.name,
    required this.category,
    required this.difficulty,
    required this.quizId,
    required this.tagline,
    required this.overview,
    required this.problem,
    required this.howItWorks,
    required this.steps,
    required this.formulas,
    required this.advantages,
    required this.inputs,
    required this.outputs,
    required this.example,
    required this.warning,
    required this.realWorld,
    required this.limitations,
  });
}
