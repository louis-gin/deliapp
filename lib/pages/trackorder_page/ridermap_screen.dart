import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

const token =
    "pk.eyJ1IjoiYXVuZzExMjIzMyIsImEiOiJjbXZucmsyeHQwbGNyMnpzYnFyMWdvb25oIn0.1xddKv7nMSebBYvxg8S98g";

class RidermapScreen extends StatelessWidget {
  const RidermapScreen({
    super.key,
    required this.camera,
    required this.controller,
    required this.layers,
  });

  final List<Widget> layers;
  final CameraFit camera;
  final MapController? controller;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: controller,
      options: MapOptions(
        initialCameraFit: camera,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & InteractiveFlag.rotate,
        ),
      ),
      children: [TileLayer(urlTemplate: '')],
    );
  }
}
