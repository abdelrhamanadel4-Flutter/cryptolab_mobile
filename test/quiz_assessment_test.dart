import 'package:cryptolab_mobile/features/quiz/data/quiz_catalog.dart';
import 'package:cryptolab_mobile/features/quiz/domain/entities/quiz_scoring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Quiz catalog and scoring', () {
    test('contains lesson quizzes with valid answer indexes', () {
      expect(QuizCatalog.all.map((quiz) => quiz.id).toSet(), {
        'md5-basics',
        'sdes-basics',
        'rsa-basics',
        'dh-basics',
        'des-basics',
        'sha-1-basics',
        'dss-basics',
      });
      for (final quiz in QuizCatalog.all) {
        expect(quiz.questions.length, greaterThanOrEqualTo(4));
        for (final question in quiz.questions) {
          expect(
            question.correctIndex,
            inInclusiveRange(0, question.choices.length - 1),
          );
          expect(question.prompt.en, isNotEmpty);
          expect(question.prompt.ar, isNotEmpty);
        }
      }
    });

    test('scores selected answers and requires every question', () {
      final quiz = QuizCatalog.all.first;
      final correct = <int, int>{
        for (var index = 0; index < quiz.questions.length; index++)
          index: quiz.questions[index].correctIndex,
      };
      expect(QuizScoring.canSubmit(quiz, correct), isTrue);
      expect(QuizScoring.score(quiz, correct), quiz.questions.length);

      final partial = Map<int, int>.from(correct)..remove(0);
      expect(QuizScoring.canSubmit(quiz, partial), isFalse);

      final wrongQuestionIndex = Map<int, int>.from(correct)
        ..remove(0)
        ..[quiz.questions.length] = 0;
      expect(QuizScoring.canSubmit(quiz, wrongQuestionIndex), isFalse);

      final oneWrong = Map<int, int>.from(correct)..[0] = 1;
      expect(QuizScoring.score(quiz, oneWrong), quiz.questions.length - 1);
    });
  });
}
