// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Delivery _$DeliveryFromJson(Map<String, dynamic> json) => Delivery(
  deliveryInstruction: json['deliveryInstruction'] as String?,
  deliveryLocation: Location.fromJson(
    json['deliveryLocation'] as Map<String, dynamic>,
  ),
  pickupLocation: Location.fromJson(
    json['pickupLocation'] as Map<String, dynamic>,
  ),
  status: $enumDecode(_$DeliveryStatusEnumMap, json['status']),
  package: Package.fromJson(json['package'] as Map<String, dynamic>),
  orderId: json['orderId'] as String?,
);

Map<String, dynamic> _$DeliveryToJson(Delivery instance) => <String, dynamic>{
  'orderId': instance.orderId,
  'pickupLocation': instance.pickupLocation,
  'deliveryLocation': instance.deliveryLocation,
  'deliveryInstruction': instance.deliveryInstruction,
  'status': _$DeliveryStatusEnumMap[instance.status]!,
  'package': instance.package,
};

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.orderPlaced: 0,
  DeliveryStatus.pickedUp: 1,
  DeliveryStatus.outForDelivery: 2,
  DeliveryStatus.delivered: 3,
};
