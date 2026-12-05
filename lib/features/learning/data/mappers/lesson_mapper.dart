import '../models/lesson_dto.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_catalog.dart';
import '../../domain/entities/localized_text.dart';

extension LocalizedTextDtoMapper on LocalizedTextDto {
  LocalizedText toEntity() => LocalizedText(en: en, ar: ar);
}

extension LessonStepDtoMapper on LessonStepDto {
  LessonStep toEntity() =>
      LessonStep(title: title.toEntity(), body: body.toEntity());
}

extension LessonDtoMapper on LessonDto {
  Lesson toEntity() => Lesson(
    id: id,
    name: name,
    category: category,
    difficulty: difficulty,
    quizId: quizId,
    tagline: tagline.toEntity(),
    overview: overview.toEntity(),
    problem: problem.toEntity(),
    howItWorks: howItWorks.toEntity(),
    steps: steps.map((step) => step.toEntity()).toList(),
    formulas: formulas.map((item) => item.toEntity()).toList(),
    advantages: advantages.map((item) => item.toEntity()).toList(),
    inputs: inputs.map((item) => item.toEntity()).toList(),
    outputs: outputs.map((item) => item.toEntity()).toList(),
    example: example.toEntity(),
    warning: warning.toEntity(),
    realWorld: realWorld.toEntity(),
    limitations: limitations.toEntity(),
  );
}

extension LessonCatalogDtoMapper on LessonCatalogDto {
  LessonCatalog toEntity() => LessonCatalog(
    note: note.toEntity(),
    algorithms: algorithms.map((lesson) => lesson.toEntity()).toList(),
  );
}
