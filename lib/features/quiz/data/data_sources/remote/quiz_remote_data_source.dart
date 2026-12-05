import '../../../../../core/networking/api_result.dart';
import '../../../domain/entities/quiz_attempt.dart';

abstract class QuizRemoteDataSource {
  Future<ApiResult<QuizAttempt>> saveAttempt({
    required String uid,
    required QuizAttempt attempt,
  });

  Future<ApiResult<List<QuizAttempt>>> getHistory(String uid);
}
