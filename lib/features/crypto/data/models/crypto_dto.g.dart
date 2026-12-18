// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoRequestDto _$CryptoRequestDtoFromJson(Map<String, dynamic> json) =>
    CryptoRequestDto(
      algorithm: json['algorithm'] as String,
      message: json['message'] as String,
      key: json['key'] as String? ?? '',
      p: (json['p'] as num?)?.toInt(),
      q: (json['q'] as num?)?.toInt(),
      e: (json['e'] as num?)?.toInt(),
      mode: json['mode'] as String?,
      iv: json['iv'] as String?,
    );

Map<String, dynamic> _$CryptoRequestDtoToJson(CryptoRequestDto instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'message': instance.message,
      'key': instance.key,
      'p': instance.p,
      'q': instance.q,
      'e': instance.e,
      'mode': instance.mode,
      'iv': instance.iv,
    };

CryptoResponseDto _$CryptoResponseDtoFromJson(Map<String, dynamic> json) =>
    CryptoResponseDto(
      algorithm: json['algorithm'] as String,
      result: json['result'] as String,
      publicKey: json['public_key'] as Map<String, dynamic>?,
      privateKey: json['private_key'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CryptoResponseDtoToJson(CryptoResponseDto instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'result': instance.result,
      'public_key': instance.publicKey,
      'private_key': instance.privateKey,
    };
