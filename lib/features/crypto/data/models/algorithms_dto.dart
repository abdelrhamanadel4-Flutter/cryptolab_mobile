import 'package:json_annotation/json_annotation.dart';

part 'algorithms_dto.g.dart';

@JsonSerializable()
class AlgorithmsDto {
  final List<String> hashing;

  final List<String> encryption;

  @JsonKey(name: 'key_exchange')
  final List<String> keyExchange;

  @JsonKey(name: 'text_encryption')
  final List<String> textEncryption;

  @JsonKey(name: 'key_generation')
  final List<String> keyGeneration;

  final List<String> simulation;

  final List<String> notes;

  final String? note;

  AlgorithmsDto({
    this.hashing = const [],
    this.encryption = const [],
    this.keyExchange = const [],
    this.textEncryption = const [],
    this.keyGeneration = const [],
    this.simulation = const [],
    this.notes = const [],
    this.note,
  });

  factory AlgorithmsDto.fromJson(Map<String, dynamic> json) =>
      _$AlgorithmsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AlgorithmsDtoToJson(this);
}
