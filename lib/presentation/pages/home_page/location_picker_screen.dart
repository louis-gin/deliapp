import 'package:deliapp/domain/model/location.dart';
import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;

/// Returns a selection only after confirmation; Back leaves the form untouched.
class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({
    super.key,
    required this.title,
    required this.address,
    this.initialLocation,
  });

  final String title;
  final String address;
  final Location? initialLocation;

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  mapbox.MapboxMap? _map;
  late final mapbox.CameraViewportState _viewport;
  bool _loaded = false;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Start at the saved pin, otherwise show Yangon for manual selection.
    _viewport = mapbox.CameraViewportState(
      center: mapbox.Point(
        coordinates: mapbox.Position(
          widget.initialLocation?.longitude ?? 96.1951,
          widget.initialLocation?.latitude ?? 16.8661,
        ),
      ),
      zoom: widget.initialLocation == null ? 12 : 16,
      bearing: 0,
      pitch: 0,
    );
  }

  Future<void> _confirm() async {
    final map = _map;
    if (map == null || !_loaded || _saving) return;
    setState(() => _saving = true);
    try {
      final camera = await map.getCameraState();
      if (!mounted) return;
      final coordinates = camera.center.coordinates;
      final latitude = coordinates.lat.toDouble();
      // Normalize longitude when panning across the antimeridian.
      final longitude = ((coordinates.lng.toDouble() + 180) % 360) - 180;
      if (!latitude.isFinite || !longitude.isFinite || latitude.abs() > 90) {
        throw StateError('Invalid map coordinates');
      }
      Navigator.of(context).pop(
        Location(
          address: widget.address,
          latitude: latitude,
          longitude: longitude,
          phoneNumber: "",
        ),
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not select this location. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            'Move and zoom the map to place the pin at your location.',
          ),
        ),
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: mapbox.MapWidget(
                  viewport: _viewport,
                  onMapCreated: (map) => _map = map,
                  onMapLoadedListener: (_) {
                    if (mounted) {
                      setState(() {
                        _loaded = true;
                        _error = null;
                      });
                    }
                  },
                  onMapLoadErrorListener: (_) {
                    if (mounted) {
                      setState(() {
                        _loaded = false;
                        _error =
                            'Map could not load. Check your connection and reopen the map.';
                      });
                    }
                  },
                ),
              ),
              IgnorePointer(
                child: Transform.translate(
                  offset: const Offset(0, -24),
                  child: const Icon(
                    Icons.location_pin,
                    size: 48,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (!_loaded && _error == null) const Text('Loading map...'),
                ElevatedButton(
                  onPressed: _loaded && !_saving ? _confirm : null,
                  child: Text(_saving ? 'Selecting...' : 'Use this location'),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
