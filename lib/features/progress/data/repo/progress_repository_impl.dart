import 'package:injectable/injectable.dart';

import 'package:cryptolab_mobile/core/networking/api_result.dart';
import 'package:cryptolab_mobile/features/progress/data/data_sources/remote/progress_remote_data_source.dart';
import 'package:cryptolab_mobile/features/progress/domain/entities/lesson_progress.dart';
import 'package:cryptolab_mobile/features/progress/domain/repo/progress_repository.dart';

@Injectable(as: ProgressRepository)
class ProgressRepositoryImpl implements ProgressRepository {
  final ProgressRemoteDataSource _remote;

  ProgressRepositoryImpl(this._remote);

  @override
  Future<ApiResult<List<LessonProgress>>> getProgress(String uid) =>
      _remote.getProgress(uid);

  @override
  Future<ApiResult<void>> setLessonProgress({
    required String uid,
    required String lessonId,
    required String algorithmId,
    required bool completed,
  }) => _remote.setLessonProgress(
    uid: uid,
    lessonId: lessonId,
    algorithmId: algorithmId,
    completed: completed,
  );
}
