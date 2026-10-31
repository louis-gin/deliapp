import 'package:deliapp/model/item.dart';

class Order {
  final int packageType;
  final int packageWeight;
  final Dimension packageDiemension;
  final Location pickupLocation;
  final Location deliveryLocation;
  final String deliveryInstruction = "";

  Order({
    required this.packageType,
    required this.packageDiemension,
    required this.packageWeight,
    required this.deliveryLocation,
    required this.pickupLocation,
  });
}

class Dimension {
  final int length;
  final int width;
  final int height;

  Dimension({required this.length, required this.width, required this.height});
}
