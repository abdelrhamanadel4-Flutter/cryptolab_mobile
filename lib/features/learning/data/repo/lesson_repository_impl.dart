import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../data/data_sources/local/lesson_local_data_source.dart';
import '../../domain/entities/lesson_catalog.dart';
import '../../domain/repo/lesson_repository.dart';

@Injectable(as: LessonRepository)
class LessonRepositoryImpl implements LessonRepository {
  final LessonLocalDataSource _localDataSource;

  LessonRepositoryImpl(this._localDataSource);

  @override
  Future<ApiResult<LessonCatalog>> getCatalog() =>
      _localDataSource.getCatalog();
}
