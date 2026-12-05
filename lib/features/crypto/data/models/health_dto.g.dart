// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthDto _$HealthDtoFromJson(Map<String, dynamic> json) => HealthDto(
  status: json['status'] as String,
  service: json['service'] as String,
);

Map<String, dynamic> _$HealthDtoToJson(HealthDto instance) => <String, dynamic>{
  'status': instance.status,
  'service': instance.service,
};
