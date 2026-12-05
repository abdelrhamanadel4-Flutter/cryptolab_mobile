// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dh_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DhRequestDto _$DhRequestDtoFromJson(Map<String, dynamic> json) => DhRequestDto(
  prime: (json['prime'] as num?)?.toInt() ?? 23,
  base: (json['base'] as num?)?.toInt() ?? 5,
  privateA: (json['private_a'] as num?)?.toInt() ?? 6,
  privateB: (json['private_b'] as num?)?.toInt() ?? 15,
);

Map<String, dynamic> _$DhRequestDtoToJson(DhRequestDto instance) =>
    <String, dynamic>{
      'prime': instance.prime,
      'base': instance.base,
      'private_a': instance.privateA,
      'private_b': instance.privateB,
    };

DhResponseDto _$DhResponseDtoFromJson(Map<String, dynamic> json) =>
    DhResponseDto(
      publicA: (json['public_a'] as num).toInt(),
      publicB: (json['public_b'] as num).toInt(),
      sharedKeyA: (json['shared_key_a'] as num).toInt(),
      sharedKeyB: (json['shared_key_b'] as num).toInt(),
      keysMatch: json['keys_match'] as bool,
    );

Map<String, dynamic> _$DhResponseDtoToJson(DhResponseDto instance) =>
    <String, dynamic>{
      'public_a': instance.publicA,
      'public_b': instance.publicB,
      'shared_key_a': instance.sharedKeyA,
      'shared_key_b': instance.sharedKeyB,
      'keys_match': instance.keysMatch,
    };
