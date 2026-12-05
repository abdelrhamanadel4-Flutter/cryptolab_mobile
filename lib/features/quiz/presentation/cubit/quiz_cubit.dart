import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../data/quiz_catalog.dart';
import '../../domain/entities/quiz_attempt.dart';
import '../../domain/entities/quiz_scoring.dart';
import '../../domain/use_cases/get_quiz_history_use_case.dart';
import '../../domain/use_cases/save_quiz_attempt_use_case.dart';
import 'quiz_state.dart';

@injectable
class QuizCubit extends Cubit<QuizState> {
  final AuthCubit _authCubit;
  final GetQuizHistoryUseCase _getHistoryUseCase;
  final SaveQuizAttemptUseCase _saveAttemptUseCase;

  QuizCubit(this._authCubit, this._getHistoryUseCase, this._saveAttemptUseCase)
    : super(const QuizState());

  Future<void> loadHistory() async {
    final uid = _authCubit.state.user?.uid;
    if (uid == null) {
      emit(state.copyWith(status: QuizStatus.ready));
      return;
    }
    emit(state.copyWith(status: QuizStatus.loading, clearError: true));
    final result = await _getHistoryUseCase.invoke(uid);
    switch (result) {
      case Success(data: final history):
        emit(state.copyWith(status: QuizStatus.ready, history: history));
      case Failure(error: final error):
        emit(state.copyWith(status: QuizStatus.error, error: error));
    }
  }

  void start(String quizId) {
    final quiz = QuizCatalog.byId(quizId);
    if (quiz == null) {
      emit(
        state.copyWith(
          status: QuizStatus.error,
          error: const ApiErrorModel(
            code: 'quiz_not_found',
            message: 'This quiz is not available.',
          ),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: QuizStatus.taking,
        quiz: quiz,
        questionIndex: 0,
        answers: const {},
        clearAttempt: true,
        clearError: true,
      ),
    );
  }

  void selectAnswer(int index) {
    if (state.status != QuizStatus.taking || state.quiz == null) return;
    final choices = state.quiz!.questions[state.questionIndex].choices;
    if (index < 0 || index >= choices.length) return;
    emit(
      state.copyWith(
        answers: {...state.answers, state.questionIndex: index},
        clearError: true,
      ),
    );
  }

  bool goToQuestion(int index) {
    final quiz = state.quiz;
    if (state.status != QuizStatus.taking || quiz == null) return false;
    if (index < 0 || index >= quiz.questions.length) return false;
    emit(state.copyWith(questionIndex: index, clearError: true));
    return true;
  }

  Future<void> submit() async {
    if (state.status != QuizStatus.taking || state.quiz == null) return;
    final quiz = state.quiz!;
    if (!QuizScoring.canSubmit(quiz, state.answers)) {
      emit(
        state.copyWith(
          error: const ApiErrorModel(
            code: 'answer_required',
            message: 'Answer every question before finishing.',
          ),
        ),
      );
      return;
    }
    final selected = List<int?>.generate(
      quiz.questions.length,
      (index) => state.answers[index],
    );
    final correct = QuizScoring.correctAnswers(quiz);
    final attempt = QuizAttempt(
      quizId: quiz.id,
      algorithmId: quiz.algorithmId,
      score: QuizScoring.score(quiz, state.answers),
      total: quiz.questions.length,
      selectedAnswers: selected,
      correctAnswers: correct,
      completedAt: DateTime.now(),
    );
    emit(state.copyWith(status: QuizStatus.saving, attempt: attempt));
    await _persist(attempt);
  }

  Future<void> retrySaving() async {
    final attempt = state.attempt;
    if (attempt == null ||
        attempt.id.isNotEmpty ||
        state.status == QuizStatus.saving) {
      return;
    }
    emit(state.copyWith(status: QuizStatus.saving, clearError: true));
    await _persist(attempt);
  }

  Future<void> _persist(QuizAttempt attempt) async {
    final uid = _authCubit.state.user?.uid;
    if (uid == null) {
      emit(
        state.copyWith(
          status: QuizStatus.completed,
          error: const ApiErrorModel(
            code: 'unauthorized',
            message: 'Sign in to save quiz results.',
          ),
        ),
      );
      return;
    }
    final result = await _saveAttemptUseCase.invoke(uid: uid, attempt: attempt);
    switch (result) {
      case Success(data: final saved):
        emit(
          state.copyWith(
            status: QuizStatus.completed,
            attempt: saved,
            history: [saved, ...state.history],
            clearError: true,
          ),
        );
      case Failure(error: final error):
        emit(state.copyWith(status: QuizStatus.completed, error: error));
    }
  }
}
