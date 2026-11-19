import 'dart:convert';

import 'package:deliapp/domain/model/location.dart';
import 'package:deliapp/domain/model/locationroute_state.dart';
import 'package:deliapp/domain/model/routeresult.dart';
import 'package:deliapp/infrastructure/service/direction_service.dart';
import 'package:deliapp/presentation/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocator/geolocator.dart' as geo;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

final routeLocationMapProvider = StateNotifierProvider.autoDispose
    .family<RouteLocationMapProvider, LocationrouteState, String>((
      ref,
      orderId,
    ) {
      // final deliveryService = ref.watch(deli)

      return RouteLocationMapProvider();
    });

class RouteLocationMapProvider extends StateNotifier<LocationrouteState> {
  RouteLocationMapProvider() : super(LocationrouteState(isLoading: true));

  MapboxMap? _mapboxMap;
  geo.Position? _position;
  PointAnnotation? _driverMarker;
  PointAnnotationManager? _annotationManager;
  CircleAnnotationManager? _deliveryMarkerManager;

  static const String _routeSourceId = "route-source";
  static const String _routeLayerId = "route-layer";

  final DirectionService _directionService = DirectionService();

  Future<void> onMapCreated(MapboxMap mapboxmap) async {
    try {
      _mapboxMap = mapboxmap;
      _annotationManager = await mapboxmap.annotations
          .createPointAnnotationManager(id: "driver-layer");

      await mapboxmap.location.updateSettings(
        LocationComponentSettings(
          enabled: true,
          pulsingEnabled: true,
          showAccuracyRing: true,
        ),
      );

      await initLocation();
    } catch (e) {
      throw StateError("map loading error!");
    } finally {
      if (mounted) state = state.copyWith(isLoading: false);
    }
  }

  Future<void> initLocation() async {
    // fetch delivery by id

    final driverLocation = Location(
      address: "Min Ye Kyaw",
      phoneNumber: "1209",
      latitude: 16.886088945103776,
      longitude: 96.19258653049118,
    );
    final pickupLocation = Location(
      address: "Bo Min Yaung St",
      phoneNumber: "34445",
      latitude: 16.869676066499864,
      longitude: 96.18605571736485,
    );
    final deliveryLocation = Location(
      address: "Thu Nandar St",
      phoneNumber: "12345",
      latitude: 16.825395244231377,
      longitude: 96.19209492497447,
    );

    // show locations with marker

    await _showLocationsWithMarker(
      driverLocation,
      pickupLocation,
      deliveryLocation,
    );

    await goToLocation(driverLocation.longitude!, driverLocation.latitude!);

    final route = await _directionService.getRoute(
      driverLat: driverLocation.latitude!,
      driverLng: driverLocation.longitude!,
      // pickupLng: needsPickup ? pickup.longitude : null,
      // pickupLat: needsPickup ? pickup.latitude : null,
      pickupLng: pickupLocation.longitude!,
      pickupLat: pickupLocation.latitude!,
      destinationLng: deliveryLocation.longitude!,
      destinationLat: deliveryLocation.latitude!,
    );

    if (!mounted || route == null) return;

    // draw routes for driver, pickup, destination
    await _drawRoute(route);

    // zoom map fit size
    await _fitRouterBounds(route);
  }

  Future<void> _showLocationsWithMarker(
    Location driver,
    Location pickup,
    Location destination,
  ) async {
    final map = _mapboxMap;
    if (map == null) return;

    final manager = _deliveryMarkerManager ??= await map.annotations
        .createCircleAnnotationManager();

    await manager.deleteAll();

    await manager.create(
      CircleAnnotationOptions(
        geometry: Point(
          coordinates: Position(driver.longitude!, driver.latitude!),
        ),
        circleRadius: 9,
        circleColor: Colors.amber.toARGB32(),
        circleStrokeColor: 0xFFFFFFFF,
        circleStrokeWidth: 2,
      ),
    );

    await manager.create(
      CircleAnnotationOptions(
        geometry: Point(
          coordinates: Position(pickup.longitude!, pickup.latitude!),
        ),
        circleRadius: 9,
        circleColor: Colors.green.toARGB32(),
        circleStrokeColor: 0xFFFFFFFF,
        circleStrokeWidth: 2,
      ),
    );

    await manager.create(
      CircleAnnotationOptions(
        geometry: Point(
          coordinates: Position(destination.longitude!, destination.latitude!),
        ),
        circleRadius: 9,
        circleColor: Colors.blue.toARGB32(),
        circleStrokeColor: 0xFFFFFFFF,
        circleStrokeWidth: 2,
      ),
    );
  }

  Future<void> goToLocation(double lng, double lat, {double zoom = 10}) async {
    await _mapboxMap?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(lng, lat)),
        zoom: zoom,
        bearing: 0,
        pitch: 0,
      ),
      MapAnimationOptions(duration: 1500),
    );
  }

  Future<void> _drawRoute(RouteResult route) async {
    final map = _mapboxMap;

    final geoJson = {
      'type': 'Feature',
      'geometry': {'type': 'LineString', 'coordinates': route.coordinates},
    };

    await map?.addSource(
      GeoJsonSource(id: _routeSourceId, data: jsonEncode(geoJson)),
    );

    await map?.addLayer(
      LineLayer(
        id: _routeLayerId,
        sourceId: _routeSourceId,
        lineColor: 0xff4A90d9,
        lineWidth: 5.0,
        lineCap: LineCap.ROUND,
        lineJoin: LineJoin.ROUND,
      ),
    );
  }

  Future<void> _fitRouterBounds(RouteResult route) async {
    if (route.coordinates.isEmpty) return;

    double minLng = route.coordinates[0][0];
    double maxLng = route.coordinates[0][0];
    double minLat = route.coordinates[0][1];
    double maxLat = route.coordinates[0][1];

    for (final c in route.coordinates) {
      if (c[0] < minLng) minLng = c[0];
      if (c[0] > maxLng) maxLng = c[0];
      if (c[1] < minLat) minLat = c[1];
      if (c[1] > maxLat) maxLat = c[1];
    }

    await _mapboxMap
        ?.cameraForCoordinateBounds(
          CoordinateBounds(
            southwest: Point(coordinates: Position(minLng, minLat)),
            northeast: Point(coordinates: Position(maxLng, maxLat)),
            infiniteBounds: false,
          ),
          MbxEdgeInsets(top: 100, left: 50, bottom: 200, right: 50),
          null,
          null,
          null,
          null,
        )
        .then(
          (camera) =>
              _mapboxMap?.flyTo(camera, MapAnimationOptions(duration: 1500)),
        );
  }
}
