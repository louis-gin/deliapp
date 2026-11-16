import 'package:deliapp/domain/model/delivery.dart';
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

      final delivery = Delivery.fronJson(json);

      return delivery;
    } catch (e) {
      return null;
    }
  }
}
