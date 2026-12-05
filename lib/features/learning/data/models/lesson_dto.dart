import 'package:json_annotation/json_annotation.dart';

part 'lesson_dto.g.dart';

@JsonSerializable()
class LessonCatalogDto {
  final LocalizedTextDto note;
  final List<LessonDto> algorithms;

  LessonCatalogDto({required this.note, required this.algorithms});

  factory LessonCatalogDto.fromJson(Map<String, dynamic> json) =>
      _$LessonCatalogDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LessonCatalogDtoToJson(this);
}

@JsonSerializable()
class LocalizedTextDto {
  final String en;
  final String ar;

  LocalizedTextDto({required this.en, required this.ar});

  factory LocalizedTextDto.fromJson(Map<String, dynamic> json) =>
      _$LocalizedTextDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LocalizedTextDtoToJson(this);
}

@JsonSerializable()
class LessonStepDto {
  final LocalizedTextDto title;
  final LocalizedTextDto body;

  LessonStepDto({required this.title, required this.body});

  factory LessonStepDto.fromJson(Map<String, dynamic> json) =>
      _$LessonStepDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LessonStepDtoToJson(this);
}

@JsonSerializable()
class LessonDto {
  final String id;
  final String name;
  final String category;
  final String difficulty;
  final String quizId;
  final LocalizedTextDto tagline;
  final LocalizedTextDto overview;
  final LocalizedTextDto problem;
  final LocalizedTextDto howItWorks;
  final List<LessonStepDto> steps;
  final List<LocalizedTextDto> formulas;
  final List<LocalizedTextDto> advantages;
  final List<LocalizedTextDto> inputs;
  final List<LocalizedTextDto> outputs;
  final LocalizedTextDto example;
  final LocalizedTextDto warning;
  final LocalizedTextDto realWorld;
  final LocalizedTextDto limitations;

  LessonDto({
    required this.id,
    required this.name,
    required this.category,
    required this.difficulty,
    required this.quizId,
    required this.tagline,
    required this.overview,
    required this.problem,
    required this.howItWorks,
    required this.steps,
    required this.formulas,
    required this.advantages,
    required this.inputs,
    required this.outputs,
    required this.example,
    required this.warning,
    required this.realWorld,
    required this.limitations,
  });

  factory LessonDto.fromJson(Map<String, dynamic> json) =>
      _$LessonDtoFromJson(json);

  Map<String, dynamic> toJson() => _$LessonDtoToJson(this);
}
