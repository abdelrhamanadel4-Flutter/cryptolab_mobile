// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_crypto_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TextCryptoRequestDto _$TextCryptoRequestDtoFromJson(
  Map<String, dynamic> json,
) => TextCryptoRequestDto(
  message: json['message'] as String,
  key: json['key'] as String,
);

Map<String, dynamic> _$TextCryptoRequestDtoToJson(
  TextCryptoRequestDto instance,
) => <String, dynamic>{'message': instance.message, 'key': instance.key};

TextCryptoResponseDto _$TextCryptoResponseDtoFromJson(
  Map<String, dynamic> json,
) => TextCryptoResponseDto(
  algorithm: json['algorithm'] as String,
  result: json['result'] as String,
  blockCount: (json['block_count'] as num).toInt(),
);

Map<String, dynamic> _$TextCryptoResponseDtoToJson(
  TextCryptoResponseDto instance,
) => <String, dynamic>{
  'algorithm': instance.algorithm,
  'result': instance.result,
  'block_count': instance.blockCount,
};
