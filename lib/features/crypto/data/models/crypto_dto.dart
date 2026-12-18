import 'package:json_annotation/json_annotation.dart';

part 'crypto_dto.g.dart';

@JsonSerializable()
class CryptoRequestDto {
  final String algorithm;
  final String message;
  final String key;
  final int? p;
  final int? q;
  final int? e;
  final String? mode;
  final String? iv;

  CryptoRequestDto({
    required this.algorithm,
    required this.message,
    this.key = '',
    this.p,
    this.q,
    this.e,
    this.mode,
    this.iv,
  });

  factory CryptoRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CryptoRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CryptoRequestDtoToJson(this);
}

@JsonSerializable()
class CryptoResponseDto {
  final String algorithm;
  final String result;

  @JsonKey(name: 'public_key')
  final Map<String, dynamic>? publicKey;

  @JsonKey(name: 'private_key')
  final Map<String, dynamic>? privateKey;

  CryptoResponseDto({
    required this.algorithm,
    required this.result,
    this.publicKey,
    this.privateKey,
  });

  factory CryptoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CryptoResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CryptoResponseDtoToJson(this);
}
