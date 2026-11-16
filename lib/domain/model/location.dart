import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'location.g.dart';

@JsonSerializable()
class Location {
  final double? longitude;
  final double? latitude;
  final String address;
  final String phoneNumber;

  Location({
    required this.address,
    required this.phoneNumber,
    this.latitude,
    this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
