import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/quiz_attempt.dart';
import '../../domain/repo/quiz_repository.dart';
import '../data_sources/remote/quiz_remote_data_source.dart';

@Injectable(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource _remote;

  QuizRepositoryImpl(this._remote);

  @override
  Future<ApiResult<QuizAttempt>> saveAttempt({
    required String uid,
    required QuizAttempt attempt,
  }) => _remote.saveAttempt(uid: uid, attempt: attempt);

  @override
  Future<ApiResult<List<QuizAttempt>>> getHistory(String uid) =>
      _remote.getHistory(uid);
}
