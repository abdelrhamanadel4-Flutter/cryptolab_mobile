import '../../../../core/networking/api_result.dart';
import '../entities/lesson_progress.dart';

abstract class ProgressRepository {
  Future<ApiResult<List<LessonProgress>>> getProgress(String uid);

  Future<ApiResult<void>> setLessonProgress({
    required String uid,
    required String lessonId,
    required String algorithmId,
    required bool completed,
  });
}
