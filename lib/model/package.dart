class Package {
  final int packageType;
  final double packageWeight;
  final Dimension packageDimension;

  Package({
    required this.packageType,
    required this.packageWeight,
    required this.packageDimension,
  });
}

class Dimension {
  final double length;
  final double width;
  final double height;

  const Dimension({
    required this.length,
    required this.width,
    required this.height,
  });

  Map<String, dynamic> toJson() => {
    'length': length,
    'width': width,
    'height': height,
  };
}
