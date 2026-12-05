import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/lesson_catalog.dart';
import '../../domain/repo/lesson_repository.dart';

@injectable
class GetLessonCatalogUseCase {
  final LessonRepository _repository;

  GetLessonCatalogUseCase(this._repository);

  Future<ApiResult<LessonCatalog>> invoke() => _repository.getCatalog();
}
