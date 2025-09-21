// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'busModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusModel _$BusModelFromJson(Map<String, dynamic> json) => BusModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  numberPlate: json['numberPlate'] as String?,
  busDriverId: (json['busDriverId'] as num?)?.toInt(),
)..driver = json['driver'] as String?;

Map<String, dynamic> _$BusModelToJson(BusModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'numberPlate': instance.numberPlate,
  'busDriverId': instance.busDriverId,
  'driver': instance.driver,
};
