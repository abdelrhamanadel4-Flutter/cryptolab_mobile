import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../mappers/lesson_mapper.dart';
import '../../models/lesson_dto.dart';
import '../../../domain/entities/lesson_catalog.dart';
import '../../extended_lesson_content.dart';

abstract class LessonLocalDataSource {
  Future<ApiResult<LessonCatalog>> getCatalog();
}

@Injectable(as: LessonLocalDataSource)
class LessonLocalDataSourceImpl implements LessonLocalDataSource {
  static const String _assetPath = 'assets/content/lessons.json';

  LessonCatalog? _cache;

  @override
  Future<ApiResult<LessonCatalog>> getCatalog() async {
    if (_cache != null) return ApiResult.success(_cache!);
    try {
      final raw = await rootBundle.loadString(_assetPath);
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final dto = LessonCatalogDto.fromJson(json);
      final originalCatalog = dto.toEntity();
      final catalog = LessonCatalog(
        note: originalCatalog.note,
        algorithms: [...originalCatalog.algorithms, ...extendedLessons],
      );
      _cache = catalog;
      return ApiResult.success(catalog);
    } catch (error) {
      return ApiResult.failure(
        ApiErrorModel(
          code: 'local',
          message: 'Could not load the lesson content. $error',
        ),
      );
    }
  }
}
