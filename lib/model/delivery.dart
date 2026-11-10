import 'package:deliapp/model/location.dart';
import 'package:deliapp/model/package.dart';

class Delivery {
  final Location pickupLocation;
  final Location deliveryLocation;
  final String deliveryInstruction;
  final DeliveryStatus status;
  final Package package;

  Delivery({
    required this.deliveryInstruction,
    required this.deliveryLocation,
    required this.pickupLocation,
    required this.status,
    required this.package,
  });
}

enum DeliveryStatus { orderPlaced, pickedUp, outForDelivery, delivered }

enum PaymentMethod { cashOnPickup, cashOnDelivery }
