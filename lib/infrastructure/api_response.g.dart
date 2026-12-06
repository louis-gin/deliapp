// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse _$ApiResponseFromJson(Map<String, dynamic> json) => ApiResponse(
  deliveries: (json['deliveries'] as List<dynamic>?)
      ?.map((e) => Delivery.fromJson(e as Map<String, dynamic>))
      .toList(),
  delivery: json['delivery'] == null
      ? null
      : Delivery.fromJson(json['delivery'] as Map<String, dynamic>),
  isSuccess: json['isSuccess'] as bool?,
  message: json['message'] as String?,
  orderId: json['orderId'] as String?,
);

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'delivery': instance.delivery,
      'deliveries': instance.deliveries,
      'message': instance.message,
      'isSuccess': instance.isSuccess,
    };
