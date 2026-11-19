import 'package:deliapp/application/route_location_map_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class RouteLocationMap extends ConsumerWidget {
  const RouteLocationMap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(routeLocationMapProvider("123").notifier);
    final mapstate = ref.watch(routeLocationMapProvider("123"));

    return Stack(
      fit: StackFit.expand,
      children: [
        MapWidget(
          key: const ValueKey("locationRouteKey"),
          onMapCreated: notifier.onMapCreated,
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
            Factory<OneSequenceGestureRecognizer>(
              () => EagerGestureRecognizer(),
            ),
          },
        ),
        if (mapstate.isLoading ?? false)
          const Positioned.fill(
            child: ColoredBox(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Loading map...'),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
