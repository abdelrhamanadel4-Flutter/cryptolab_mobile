import 'package:json_annotation/json_annotation.dart';

part 'hash_dto.g.dart';

@JsonSerializable()
class HashRequestDto {
  final String algorithm;
  final String message;

  HashRequestDto({this.algorithm = 'md5', required this.message});

  factory HashRequestDto.fromJson(Map<String, dynamic> json) =>
      _$HashRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$HashRequestDtoToJson(this);
}

@JsonSerializable()
class HashResponseDto {
  final String algorithm;
  final String input;
  final String hash;

  @JsonKey(name: 'hash_length')
  final int hashLength;

  HashResponseDto({
    required this.algorithm,
    required this.input,
    required this.hash,
    required this.hashLength,
  });

  factory HashResponseDto.fromJson(Map<String, dynamic> json) =>
      _$HashResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$HashResponseDtoToJson(this);
}
