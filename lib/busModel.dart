import 'package:json_annotation/json_annotation.dart';

part 'busModel.g.dart'; // This file will be generated

@JsonSerializable()
class BusModel {
  int? id;
  String? name;
  String? numberPlate;
  int? busDriverId;
  String? driver;

  BusModel({required this.id, required this.name, required this.numberPlate, required this.busDriverId});

  factory BusModel.fromJson(Map<String, dynamic> json) => _$BusModelFromJson(json);
  Map<String, dynamic> toJson() => _$BusModelToJson(this);
}