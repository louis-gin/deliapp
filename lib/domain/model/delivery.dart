import 'package:deliapp/domain/model/location.dart';
import 'package:deliapp/domain/model/package.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delivery.g.dart';

@JsonSerializable()
class Delivery {
  final String? orderId;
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
    this.orderId,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) =>
      _$DeliveryFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryToJson(this);
}

enum DeliveryStatus {
  @JsonValue(0)
  orderPlaced,
  @JsonValue(1)
  pickedUp,
  @JsonValue(2)
  outForDelivery,
  @JsonValue(3)
  delivered,
}

enum PaymentMethod {
  @JsonValue(0)
  cashOnPickup,
  @JsonValue(1)
  cashOnDelivery,
}
