import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../repo/progress_repository.dart';

@injectable
class SetLessonProgressUseCase {
  final ProgressRepository _repository;

  SetLessonProgressUseCase(this._repository);

  Future<ApiResult<void>> invoke({
    required String uid,
    required String lessonId,
    required String algorithmId,
    required bool completed,
  }) => _repository.setLessonProgress(
    uid: uid,
    lessonId: lessonId,
    algorithmId: algorithmId,
    completed: completed,
  );
}
