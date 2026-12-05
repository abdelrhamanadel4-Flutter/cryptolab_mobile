import 'package:json_annotation/json_annotation.dart';

part 'health_dto.g.dart';

@JsonSerializable()
class HealthDto {
  final String status;
  final String service;

  HealthDto({required this.status, required this.service});

  factory HealthDto.fromJson(Map<String, dynamic> json) =>
      _$HealthDtoFromJson(json);

  Map<String, dynamic> toJson() => _$HealthDtoToJson(this);

  bool get isHealthy => status.toLowerCase() == 'ok';
}
