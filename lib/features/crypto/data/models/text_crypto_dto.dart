import 'package:json_annotation/json_annotation.dart';

part 'text_crypto_dto.g.dart';

@JsonSerializable()
class TextCryptoRequestDto {
  final String message;
  final String key;

  TextCryptoRequestDto({required this.message, required this.key});

  factory TextCryptoRequestDto.fromJson(Map<String, dynamic> json) =>
      _$TextCryptoRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TextCryptoRequestDtoToJson(this);
}

@JsonSerializable()
class TextCryptoResponseDto {
  final String algorithm;
  final String result;

  @JsonKey(name: 'block_count')
  final int blockCount;

  TextCryptoResponseDto({
    required this.algorithm,
    required this.result,
    required this.blockCount,
  });

  factory TextCryptoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TextCryptoResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TextCryptoResponseDtoToJson(this);
}
