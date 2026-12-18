// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simulation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SimulationRequestDto _$SimulationRequestDtoFromJson(
  Map<String, dynamic> json,
) => SimulationRequestDto(
  algorithm: json['algorithm'] as String,
  message: json['message'] as String?,
  key: json['key'] as String?,
  prime: (json['prime'] as num?)?.toInt(),
  base: (json['base'] as num?)?.toInt(),
  privateA: (json['private_a'] as num?)?.toInt(),
  privateB: (json['private_b'] as num?)?.toInt(),
  p: (json['p'] as num?)?.toInt(),
  q: (json['q'] as num?)?.toInt(),
  e: (json['e'] as num?)?.toInt(),
  mode: json['mode'] as String?,
  iv: json['iv'] as String?,
);

Map<String, dynamic> _$SimulationRequestDtoToJson(
  SimulationRequestDto instance,
) => <String, dynamic>{
  'algorithm': instance.algorithm,
  'message': ?instance.message,
  'key': ?instance.key,
  'prime': ?instance.prime,
  'base': ?instance.base,
  'private_a': ?instance.privateA,
  'private_b': ?instance.privateB,
  'p': ?instance.p,
  'q': ?instance.q,
  'e': ?instance.e,
  'mode': ?instance.mode,
  'iv': ?instance.iv,
};

SimulationStepDto _$SimulationStepDtoFromJson(Map<String, dynamic> json) =>
    SimulationStepDto(
      title: json['title'] as String,
      explanation: json['explanation'] as String,
      input: json['input'] as String,
      output: json['output'] as String,
    );

Map<String, dynamic> _$SimulationStepDtoToJson(SimulationStepDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'explanation': instance.explanation,
      'input': instance.input,
      'output': instance.output,
    };

SimulationResponseDto _$SimulationResponseDtoFromJson(
  Map<String, dynamic> json,
) => SimulationResponseDto(
  algorithm: json['algorithm'] as String,
  steps: (json['steps'] as List<dynamic>)
      .map((e) => SimulationStepDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  result: json['result'] as String,
  publicA: (json['public_a'] as num?)?.toInt(),
  publicB: (json['public_b'] as num?)?.toInt(),
  sharedKeyA: (json['shared_key_a'] as num?)?.toInt(),
  sharedKeyB: (json['shared_key_b'] as num?)?.toInt(),
  keysMatch: json['keys_match'] as bool?,
);

Map<String, dynamic> _$SimulationResponseDtoToJson(
  SimulationResponseDto instance,
) => <String, dynamic>{
  'algorithm': instance.algorithm,
  'steps': instance.steps,
  'result': instance.result,
  'public_a': instance.publicA,
  'public_b': instance.publicB,
  'shared_key_a': instance.sharedKeyA,
  'shared_key_b': instance.sharedKeyB,
  'keys_match': instance.keysMatch,
};
