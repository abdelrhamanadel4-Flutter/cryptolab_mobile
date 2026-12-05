import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/quiz_attempt.dart';
import '../repo/quiz_repository.dart';

@injectable
class GetQuizHistoryUseCase {
  final QuizRepository _repository;

  GetQuizHistoryUseCase(this._repository);

  Future<ApiResult<List<QuizAttempt>>> invoke(String uid) =>
      _repository.getHistory(uid);
}
