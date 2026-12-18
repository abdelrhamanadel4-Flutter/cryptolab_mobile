import 'package:json_annotation/json_annotation.dart';

part 'simulation_dto.g.dart';

@JsonSerializable(includeIfNull: false)
class SimulationRequestDto {
  final String algorithm;
  final String? message;
  final String? key;
  final int? prime;
  final int? base;
  @JsonKey(name: 'private_a')
  final int? privateA;
  @JsonKey(name: 'private_b')
  final int? privateB;
  final int? p;
  final int? q;
  final int? e;
  final String? mode;
  final String? iv;

  const SimulationRequestDto({
    required this.algorithm,
    this.message,
    this.key,
    this.prime,
    this.base,
    this.privateA,
    this.privateB,
    this.p,
    this.q,
    this.e,
    this.mode,
    this.iv,
  });

  factory SimulationRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SimulationRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SimulationRequestDtoToJson(this);
}

@JsonSerializable()
class SimulationStepDto {
  final String title;
  final String explanation;
  final String input;
  final String output;

  const SimulationStepDto({
    required this.title,
    required this.explanation,
    required this.input,
    required this.output,
  });

  factory SimulationStepDto.fromJson(Map<String, dynamic> json) =>
      _$SimulationStepDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SimulationStepDtoToJson(this);
}

@JsonSerializable()
class SimulationResponseDto {
  final String algorithm;
  final List<SimulationStepDto> steps;
  final String result;
  @JsonKey(name: 'public_a')
  final int? publicA;
  @JsonKey(name: 'public_b')
  final int? publicB;
  @JsonKey(name: 'shared_key_a')
  final int? sharedKeyA;
  @JsonKey(name: 'shared_key_b')
  final int? sharedKeyB;
  @JsonKey(name: 'keys_match')
  final bool? keysMatch;

  const SimulationResponseDto({
    required this.algorithm,
    required this.steps,
    required this.result,
    this.publicA,
    this.publicB,
    this.sharedKeyA,
    this.sharedKeyB,
    this.keysMatch,
  });

  factory SimulationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SimulationResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SimulationResponseDtoToJson(this);
}
