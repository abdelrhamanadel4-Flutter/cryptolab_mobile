import '../../../../core/networking/api_result.dart';
import '../../domain/entities/lesson_catalog.dart';

abstract class LessonRepository {
  Future<ApiResult<LessonCatalog>> getCatalog();
}
