import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/quiz_attempt.dart';
import '../repo/quiz_repository.dart';

@injectable
class SaveQuizAttemptUseCase {
  final QuizRepository _repository;

  SaveQuizAttemptUseCase(this._repository);

  Future<ApiResult<QuizAttempt>> invoke({
    required String uid,
    required QuizAttempt attempt,
  }) => _repository.saveAttempt(uid: uid, attempt: attempt);
}
