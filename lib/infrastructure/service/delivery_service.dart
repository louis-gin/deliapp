import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/infrastructure/apiresponse.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DeliveryService {
  final Dio _http = Dio(BaseOptions(baseUrl: dotenv.get("BACKEND_API")));

  Future<Delivery?> fetchDeliveryById(String orderId) async {
    try {
      var response = await _http.get("/deliveries");

      final json = response.data;

      if (json == null) {
        throw StateError("Delivery data is null");
      }

      final delivery = Delivery.fromJson(json);

      return delivery;
    } catch (e) {
      return null;
    }
  }

  Future<ApiResponse?> placeDeliveryOrder(Delivery delivery) async {
    ApiResponse? data;

    try {
      var response = await _http.post("/delivery", data: delivery.toJson());
      if (response.statusCode == 200) {
        data = ApiResponse.fromJson(response.data);
      } else {
        data = ApiResponse(
          isSuccess: false,
          message: "api call return unsuccess!",
        );
      }
    } catch (e) {
      data = ApiResponse(isSuccess: false, message: "api calling went wrong!");
    }

    return data;
  }
}
