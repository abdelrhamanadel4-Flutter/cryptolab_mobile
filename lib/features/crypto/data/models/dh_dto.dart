import 'package:json_annotation/json_annotation.dart';

part 'dh_dto.g.dart';

@JsonSerializable()
class DhRequestDto {
  final int prime;
  final int base;

  @JsonKey(name: 'private_a')
  final int privateA;

  @JsonKey(name: 'private_b')
  final int privateB;

  DhRequestDto({
    this.prime = 23,
    this.base = 5,
    this.privateA = 6,
    this.privateB = 15,
  });

  factory DhRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DhRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DhRequestDtoToJson(this);
}

@JsonSerializable()
class DhResponseDto {
  @JsonKey(name: 'public_a')
  final int publicA;

  @JsonKey(name: 'public_b')
  final int publicB;

  @JsonKey(name: 'shared_key_a')
  final int sharedKeyA;

  @JsonKey(name: 'shared_key_b')
  final int sharedKeyB;

  @JsonKey(name: 'keys_match')
  final bool keysMatch;

  DhResponseDto({
    required this.publicA,
    required this.publicB,
    required this.sharedKeyA,
    required this.sharedKeyB,
    required this.keysMatch,
  });

  factory DhResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DhResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DhResponseDtoToJson(this);
}
