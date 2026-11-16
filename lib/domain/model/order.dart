import 'package:deliapp/domain/model/item.dart';

enum PaymentMethod { cashOnPickup, cashOnDelivery }

class Order {
  final int packageType;
  final double packageWeight;
  final Dimension packageDimension;
  final Location pickupLocation;
  final Location deliveryLocation;
  final String deliveryInstruction;
  final PaymentMethod paymentMethod;

  const Order({
    required this.packageType,
    required this.packageDimension,
    required this.packageWeight,
    required this.deliveryLocation,
    required this.pickupLocation,
    this.deliveryInstruction = '',
    required this.paymentMethod,
  });

  // Local payload shape; align keys and package IDs with the backend contract
  // when submission is implemented. Weight is in kg, dimensions are in cm.
  Map<String, dynamic> toJson() => {
    'packageType': packageType,
    'packageWeight': packageWeight,
    'packageDimension': packageDimension.toJson(),
    'pickupLocation': pickupLocation.toJson(),
    'deliveryLocation': deliveryLocation.toJson(),
    'deliveryInstruction': deliveryInstruction,
    'paymentMethod': paymentMethod.name,
  };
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
