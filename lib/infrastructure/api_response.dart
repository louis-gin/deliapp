import 'package:deliapp/domain/model/delivery.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable()
class ApiResponse {
  final String? orderId;
  final Delivery? delivery;
  final List<Delivery>? deliveries;
  final String? message;
  final bool? isSuccess;

  ApiResponse({
    this.deliveries,
    this.delivery,
    this.isSuccess,
    this.message,
    this.orderId,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}
