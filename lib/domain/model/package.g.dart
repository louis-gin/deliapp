// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Package _$PackageFromJson(Map<String, dynamic> json) => Package(
      packageType: (json['packageType'] as num).toInt(),
      packageWeight: (json['packageWeight'] as num).toDouble(),
      packageDimension:
          Dimension.fromJson(json['packageDimension'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PackageToJson(Package instance) => <String, dynamic>{
      'packageType': instance.packageType,
      'packageWeight': instance.packageWeight,
      'packageDimension': instance.packageDimension,
    };

Dimension _$DimensionFromJson(Map<String, dynamic> json) => Dimension(
      length: (json['length'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

Map<String, dynamic> _$DimensionToJson(Dimension instance) => <String, dynamic>{
      'length': instance.length,
      'width': instance.width,
      'height': instance.height,
    };
