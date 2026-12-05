import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';

import '../../domain/use_cases/get_lesson_catalog_use_case.dart';
import 'lesson_catalog_state.dart';

class LessonCatalogCubit extends Cubit<LessonCatalogState> {
  final GetLessonCatalogUseCase _getCatalog;

  LessonCatalogCubit(this._getCatalog) : super(const LessonCatalogState());

  Future<void> load() async {
    if (state.status == LessonCatalogStatus.loading ||
        state.status == LessonCatalogStatus.ready) {
      return;
    }
    emit(const LessonCatalogState(status: LessonCatalogStatus.loading));
    final result = await _getCatalog.invoke();
    result.when(
      success: (catalog) => emit(
        LessonCatalogState(status: LessonCatalogStatus.ready, catalog: catalog),
      ),
      failure: (error) => emit(
        LessonCatalogState(status: LessonCatalogStatus.error, error: error),
      ),
    );
  }
}
