import 'package:deliapp/domain/model/routeresult.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DirectionService {
  final Dio _client = Dio(BaseOptions(baseUrl: ""));

  final String _token = dotenv.get("MAPBOX_ACCESS_TOKEN");

  Future<RouteResult?> getRoute({
    required double driverLng,
    required double driverLat,
    required double pickupLng,
    required double pickupLat,
    required double destinationLng,
    required double destinationLat,
    String profile = "driving",
  }) async {
    try {
      // final coords = '$originLng,$originLat;$destinationLng,$destinationLat';

      final coords = [
        '$driverLng,$driverLat',
        // if (pickupLng != null && pickupLat != null)
        '$pickupLng,$pickupLat',
        '$destinationLng,$destinationLat',
      ].join(';');

      final response = await _client.get(
        'https://api.mapbox.com/directions/v5/mapbox/$profile/$coords',
        queryParameters: {
          'access_token': _token,
          'geometries': 'geojson',
          'overview': 'full',
          'steps': true,
        },
      );

      final routes = response.data['routes'] as List;

      if (routes.isEmpty) return null;

      final route = routes[0];
      final distance = (route['distance'] as num?)?.toDouble() ?? 0.0;
      final duration = (route['duration'] as num?)?.toDouble() ?? 0.0;

      final coords2 = (route['geometry']['coordinates'] as List)
          .map<List<double>>(
            (w) => [
              (w[0] as num?)?.toDouble() ?? 0.0,
              (w[1] as num?)?.toDouble() ?? 0.0,
            ],
          )
          .toList();

      return RouteResult(
        coordinates: coords2,
        distanceMeters: distance,
        durationSeconds: duration,
        distanceText: _formatDistance(distance),
        durationText: _formatDuration(duration),
      );
    } catch (e) {
      return null;
    }
  }

  String _formatDistance(double meters) {
    if (meters >= 1000) return '${(meters / 1000).toStringAsFixed(1)} km';
    return '${meters.toInt()} m';
  }

  String _formatDuration(double seconds) {
    final minutes = (seconds / 60).round();
    if (minutes >= 60) {
      final h = minutes ~/ 60;
      final m = minutes % 60;
      return '${h}h ${m}m';
    }

    return '$minutes min';
  }
}
