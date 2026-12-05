import '../../../../core/networking/api_error_model.dart';
import '../../data/quiz_catalog.dart';
import '../../domain/entities/quiz_attempt.dart';
import '../../domain/entities/quiz_definition.dart';

enum QuizStatus { initial, loading, ready, taking, saving, completed, error }

class QuizState {
  final QuizStatus status;
  final List<QuizAttempt> history;
  final QuizDefinition? quiz;
  final int questionIndex;
  final Map<int, int> answers;
  final QuizAttempt? attempt;
  final ApiErrorModel? error;

  const QuizState({
    this.status = QuizStatus.initial,
    this.history = const [],
    this.quiz,
    this.questionIndex = 0,
    this.answers = const {},
    this.attempt,
    this.error,
  });

  QuizState copyWith({
    QuizStatus? status,
    List<QuizAttempt>? history,
    QuizDefinition? quiz,
    bool clearQuiz = false,
    int? questionIndex,
    Map<int, int>? answers,
    QuizAttempt? attempt,
    bool clearAttempt = false,
    ApiErrorModel? error,
    bool clearError = false,
  }) => QuizState(
    status: status ?? this.status,
    history: history ?? this.history,
    quiz: clearQuiz ? null : (quiz ?? this.quiz),
    questionIndex: questionIndex ?? this.questionIndex,
    answers: answers ?? this.answers,
    attempt: clearAttempt ? null : (attempt ?? this.attempt),
    error: clearError ? null : (error ?? this.error),
  );

  static QuizDefinition? definition(String id) => QuizCatalog.byId(id);
}
