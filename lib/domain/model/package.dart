import 'package:json_annotation/json_annotation.dart';

part 'package.g.dart';

@JsonSerializable()
class Package {
  final int packageType;
  final double packageWeight;
  final Dimension packageDimension;

  Package({
    required this.packageType,
    required this.packageWeight,
    required this.packageDimension,
  });

  factory Package.fromJson(Map<String, dynamic> json) =>
      _$PackageFromJson(json);

  Map<String, dynamic> toJson() => _$PackageToJson(this);
}

@JsonSerializable()
class Dimension {
  final double length;
  final double width;
  final double height;

  const Dimension({
    required this.length,
    required this.width,
    required this.height,
  });

  factory Dimension.fromJson(Map<String, dynamic> json) =>
      _$DimensionFromJson(json);

  Map<String, dynamic> toJson() => _$DimensionToJson(this);
}
