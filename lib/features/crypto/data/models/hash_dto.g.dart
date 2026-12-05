// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hash_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HashRequestDto _$HashRequestDtoFromJson(Map<String, dynamic> json) =>
    HashRequestDto(
      algorithm: json['algorithm'] as String? ?? 'md5',
      message: json['message'] as String,
    );

Map<String, dynamic> _$HashRequestDtoToJson(HashRequestDto instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'message': instance.message,
    };

HashResponseDto _$HashResponseDtoFromJson(Map<String, dynamic> json) =>
    HashResponseDto(
      algorithm: json['algorithm'] as String,
      input: json['input'] as String,
      hash: json['hash'] as String,
      hashLength: (json['hash_length'] as num).toInt(),
    );

Map<String, dynamic> _$HashResponseDtoToJson(HashResponseDto instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'input': instance.input,
      'hash': instance.hash,
      'hash_length': instance.hashLength,
    };
