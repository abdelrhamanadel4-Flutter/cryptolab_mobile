import '../../../../core/networking/api_error_model.dart';
import '../../domain/entities/lesson_catalog.dart';

enum LessonCatalogStatus { initial, loading, ready, error }

class LessonCatalogState {
  final LessonCatalogStatus status;
  final LessonCatalog? catalog;
  final ApiErrorModel? error;

  const LessonCatalogState({
    this.status = LessonCatalogStatus.initial,
    this.catalog,
    this.error,
  });
}
