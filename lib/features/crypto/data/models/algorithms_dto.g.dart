// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'algorithms_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlgorithmsDto _$AlgorithmsDtoFromJson(Map<String, dynamic> json) =>
    AlgorithmsDto(
      hashing:
          (json['hashing'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      encryption:
          (json['encryption'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      keyExchange:
          (json['key_exchange'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      textEncryption:
          (json['text_encryption'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      keyGeneration:
          (json['key_generation'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      simulation:
          (json['simulation'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      notes:
          (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      note: json['note'] as String?,
    );

Map<String, dynamic> _$AlgorithmsDtoToJson(AlgorithmsDto instance) =>
    <String, dynamic>{
      'hashing': instance.hashing,
      'encryption': instance.encryption,
      'key_exchange': instance.keyExchange,
      'text_encryption': instance.textEncryption,
      'key_generation': instance.keyGeneration,
      'simulation': instance.simulation,
      'notes': instance.notes,
      'note': instance.note,
    };
