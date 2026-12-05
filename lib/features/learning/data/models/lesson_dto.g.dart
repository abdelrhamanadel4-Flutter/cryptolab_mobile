// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LessonCatalogDto _$LessonCatalogDtoFromJson(Map<String, dynamic> json) =>
    LessonCatalogDto(
      note: LocalizedTextDto.fromJson(json['note'] as Map<String, dynamic>),
      algorithms: (json['algorithms'] as List<dynamic>)
          .map((e) => LessonDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LessonCatalogDtoToJson(LessonCatalogDto instance) =>
    <String, dynamic>{'note': instance.note, 'algorithms': instance.algorithms};

LocalizedTextDto _$LocalizedTextDtoFromJson(Map<String, dynamic> json) =>
    LocalizedTextDto(en: json['en'] as String, ar: json['ar'] as String);

Map<String, dynamic> _$LocalizedTextDtoToJson(LocalizedTextDto instance) =>
    <String, dynamic>{'en': instance.en, 'ar': instance.ar};

LessonStepDto _$LessonStepDtoFromJson(Map<String, dynamic> json) =>
    LessonStepDto(
      title: LocalizedTextDto.fromJson(json['title'] as Map<String, dynamic>),
      body: LocalizedTextDto.fromJson(json['body'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LessonStepDtoToJson(LessonStepDto instance) =>
    <String, dynamic>{'title': instance.title, 'body': instance.body};

LessonDto _$LessonDtoFromJson(Map<String, dynamic> json) => LessonDto(
  id: json['id'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  difficulty: json['difficulty'] as String,
  quizId: json['quizId'] as String,
  tagline: LocalizedTextDto.fromJson(json['tagline'] as Map<String, dynamic>),
  overview: LocalizedTextDto.fromJson(json['overview'] as Map<String, dynamic>),
  problem: LocalizedTextDto.fromJson(json['problem'] as Map<String, dynamic>),
  howItWorks: LocalizedTextDto.fromJson(
    json['howItWorks'] as Map<String, dynamic>,
  ),
  steps: (json['steps'] as List<dynamic>)
      .map((e) => LessonStepDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  formulas: (json['formulas'] as List<dynamic>)
      .map((e) => LocalizedTextDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  advantages: (json['advantages'] as List<dynamic>)
      .map((e) => LocalizedTextDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  inputs: (json['inputs'] as List<dynamic>)
      .map((e) => LocalizedTextDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  outputs: (json['outputs'] as List<dynamic>)
      .map((e) => LocalizedTextDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  example: LocalizedTextDto.fromJson(json['example'] as Map<String, dynamic>),
  warning: LocalizedTextDto.fromJson(json['warning'] as Map<String, dynamic>),
  realWorld: LocalizedTextDto.fromJson(
    json['realWorld'] as Map<String, dynamic>,
  ),
  limitations: LocalizedTextDto.fromJson(
    json['limitations'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$LessonDtoToJson(LessonDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'difficulty': instance.difficulty,
  'quizId': instance.quizId,
  'tagline': instance.tagline,
  'overview': instance.overview,
  'problem': instance.problem,
  'howItWorks': instance.howItWorks,
  'steps': instance.steps,
  'formulas': instance.formulas,
  'advantages': instance.advantages,
  'inputs': instance.inputs,
  'outputs': instance.outputs,
  'example': instance.example,
  'warning': instance.warning,
  'realWorld': instance.realWorld,
  'limitations': instance.limitations,
};
