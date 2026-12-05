import 'package:cryptolab_mobile/core/networking/api_result.dart';
import 'package:cryptolab_mobile/features/progress/domain/entities/lesson_progress.dart';

abstract class ProgressRemoteDataSource {
  Future<ApiResult<List<LessonProgress>>> getProgress(String uid);

  Future<ApiResult<void>> setLessonProgress({
    required String uid,
    required String lessonId,
    required String algorithmId,
    required bool completed,
  });
}
