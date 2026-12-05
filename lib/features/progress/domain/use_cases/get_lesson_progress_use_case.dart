import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/lesson_progress.dart';
import '../repo/progress_repository.dart';

@injectable
class GetLessonProgressUseCase {
  final ProgressRepository _repository;

  GetLessonProgressUseCase(this._repository);

  Future<ApiResult<List<LessonProgress>>> invoke(String uid) =>
      _repository.getProgress(uid);
}
