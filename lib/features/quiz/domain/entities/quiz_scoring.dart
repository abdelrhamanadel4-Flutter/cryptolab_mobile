import 'quiz_definition.dart';

class QuizScoring {
  QuizScoring._();

  static List<int> correctAnswers(QuizDefinition quiz) =>
      quiz.questions.map((question) => question.correctIndex).toList();

  static bool canSubmit(QuizDefinition quiz, Map<int, int> answers) =>
      answers.length == quiz.questions.length &&
      List.generate(quiz.questions.length, (index) {
        final selected = answers[index];
        return selected != null &&
            selected >= 0 &&
            selected < quiz.questions[index].choices.length;
      }).every((valid) => valid);

  static int score(QuizDefinition quiz, Map<int, int> answers) => quiz.questions
      .asMap()
      .entries
      .where((entry) => answers[entry.key] == entry.value.correctIndex)
      .length;
}
