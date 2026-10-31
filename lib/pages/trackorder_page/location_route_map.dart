import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

/// Displays a route between parent-supplied points (longitude, latitude).
class LocationRouteMap extends StatefulWidget {
  const LocationRouteMap({
    super.key,
    required this.startPoint,
    required this.destination,
  });

  final Point startPoint;
  final Point destination;

  @override
  State<LocationRouteMap> createState() => _LocationRouteMapState();
}

class _LocationRouteMapState extends State<LocationRouteMap> {
  final _client = http.Client();
  MapboxMap? _map;
  CircleAnnotationManager? _markers;
  PolylineAnnotationManager? _lines;
  bool _ready = false;
  bool _preparing = false;
  bool _styleLoaded = false;
  bool _busy = false;
  int _revision = 0;
  String _message = 'Loading map…';

  @override
  void didUpdateWidget(covariant LocationRouteMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_samePoint(oldWidget.startPoint, widget.startPoint) ||
        !_samePoint(oldWidget.destination, widget.destination)) {
      _revision++;
      unawaited(_refresh());
    }
  }

  bool _samePoint(Point a, Point b) =>
      a.coordinates.lng == b.coordinates.lng &&
      a.coordinates.lat == b.coordinates.lat;

  bool _validPoint(Point point) {
    final c = point.coordinates;
    return c.lng.isFinite &&
        c.lat.isFinite &&
        c.lng >= -180 &&
        c.lng <= 180 &&
        c.lat >= -90 &&
        c.lat <= 90;
  }

  void _status(String message) {
    if (mounted) setState(() => _message = message);
  }

  Future<void> _prepareMap() async {
    final map = _map;
    if (map == null || !_styleLoaded || _ready || _preparing) return;
    _preparing = true;
    try {
      _lines = await map.annotations.createPolylineAnnotationManager();
      if (!mounted) return;
      _markers = await map.annotations.createCircleAnnotationManager();
      if (!mounted) return;
      _ready = true;
      await _refresh();
    } catch (_) {
      _status('Could not initialize the map. Please reopen this screen.');
    } finally {
      _preparing = false;
    }
  }

  Future<void> _refresh() async {
    final map = _map;
    if (!_ready || _busy || map == null || !mounted) return;
    final revision = _revision;
    bool isCurrent() => mounted && revision == _revision;
    final origin = widget.startPoint;
    final destination = widget.destination;
    setState(() {
      _busy = true;
      _message = 'Finding a driving route...';
    });
    try {
      // Remove the previous route before requesting a replacement.
      await _lines!.deleteAll();
      if (!isCurrent()) return;
      await _markers!.deleteAll();
      if (!isCurrent()) return;
      if (!_validPoint(origin) || !_validPoint(destination)) {
        _status(
          'Invalid coordinates. Use longitude (-180 to 180), then latitude (-90 to 90).',
        );
        return;
      }
      await _markers!.create(
        CircleAnnotationOptions(
          geometry: origin,
          circleRadius: 9,
          circleColor: Colors.green.toARGB32(),
          circleStrokeColor: Colors.white.toARGB32(),
          circleStrokeWidth: 3,
        ),
      );
      if (!isCurrent()) return;
      await _markers!.create(
        CircleAnnotationOptions(
          geometry: destination,
          circleRadius: 9,
          circleColor: Colors.red.toARGB32(),
          circleStrokeColor: Colors.white.toARGB32(),
          circleStrokeWidth: 3,
        ),
      );
      if (!isCurrent()) return;
      await _fit([origin, destination], revision);
      if (!isCurrent()) return;
      if (_samePoint(origin, destination)) {
        _status('Start and destination are the same location.');
        return;
      }
      _status('Finding a driving route…');
      final token = await MapboxOptions.accessToken;
      if (!isCurrent()) return;
      final start = origin.coordinates;
      final end = destination.coordinates;
      final uri = Uri.https(
        'api.mapbox.com',
        '/directions/v5/mapbox/driving/${start.lng},${start.lat};${end.lng},${end.lat}',
        {'access_token': token, 'geometries': 'geojson', 'overview': 'full'},
      );
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 20));
      if (!isCurrent()) return;
      if (response.statusCode != 200) {
        _status(
          'Route request failed (${response.statusCode}). Tap Refresh to retry.',
        );
        return;
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final routes = data['routes'] as List?;
      if (data['code'] != 'Ok' || routes == null || routes.isEmpty) {
        _status('No driving route found between these locations.');
        return;
      }
      final route = routes.first as Map<String, dynamic>;
      final coordinates = (route['geometry']['coordinates'] as List)
          .map(
            (pair) => Position(
              (pair[0] as num).toDouble(),
              (pair[1] as num).toDouble(),
            ),
          )
          .toList();
      await _lines!.create(
        PolylineAnnotationOptions(
          geometry: LineString(coordinates: coordinates),
          lineColor: Colors.blue.toARGB32(),
          lineWidth: 6,
        ),
      );
      if (!isCurrent()) return;
      await _fit([
        origin,
        ...coordinates.map((coordinate) => Point(coordinates: coordinate)),
        destination,
      ], revision);
      if (!isCurrent()) return;
      final km = (route['distance'] as num) / 1000;
      final minutes = ((route['duration'] as num) / 60).ceil();
      _status('${km.toStringAsFixed(1)} km | $minutes min');
    } on TimeoutException {
      if (isCurrent()) {
        _status('Route request timed out. Tap Refresh to retry.');
      }
    } catch (_) {
      if (isCurrent()) {
        _status('Unable to load the route. Check your connection and retry.');
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        // Parent updates during a request are rendered after it completes.
        if (revision != _revision) unawaited(_refresh());
      }
    }
  }

  Future<void> _fit(List<Point> points, int revision) async {
    if (!mounted || revision != _revision) return;
    final camera = await _map!.cameraForCoordinatesPadding(
      points,
      CameraOptions(bearing: 0, pitch: 0),
      MbxEdgeInsets(top: 35, left: 35, bottom: 35, right: 35),
      16,
      null,
    );
    if (mounted && revision == _revision) await _map!.setCamera(camera);
  }

  @override
  void dispose() {
    _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            children: [
              if (_busy) ...[
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(child: Text(_message)),
              IconButton(
                tooltip: 'Refresh route',
                onPressed: _ready && !_busy ? _refresh : null,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
        const Text('Green: start | Red: destination | Blue: route'),
        Expanded(
          child: MapWidget(
            onMapCreated: (map) {
              _map = map;
              unawaited(_prepareMap());
            },
            onStyleLoadedListener: (_) {
              _styleLoaded = true;
              unawaited(_prepareMap());
            },
            onMapLoadErrorListener: (_) =>
                _status('Map could not load. Check your internet connection.'),
          ),
        ),
      ],
    );
  }
}
