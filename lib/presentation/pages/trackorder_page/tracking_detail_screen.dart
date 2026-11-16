import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class TrackingDetailScreen extends StatefulWidget {
  const TrackingDetailScreen({super.key});

  @override
  State<TrackingDetailScreen> createState() => _TrackingDetailScreenState();
}

class _TrackingDetailScreenState extends State<TrackingDetailScreen> {
  final viewport = CameraViewportState(
    center: Point(coordinates: Position(-98.0, 39.5)),
    zoom: 2,
    bearing: 0,
    pitch: 0,
  );

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: MapWidget(viewport: viewport)),
        // SafeArea(
        //   child: Padding(
        //     padding: const EdgeInsets.all(16),
        //     child: Card(
        //       child: Padding(
        //         padding: const EdgeInsets.all(12),
        //         child: Row(
        //           children: [
        //             IconButton(
        //               onPressed: null,
        //               icon: FaIcon(FontAwesomeIcons.backward),
        //             ),
        //             Text(
        //               'Shipment Tracking',
        //               style: Theme.of(context).textTheme.titleMedium,
        //             ),
        //           ],
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        SafeArea(
          child: Container(
            margin: EdgeInsets.all(10),
            height: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      iconSize: 15,
                    ),
                    onPressed: () => context.go(AppRoute.home),
                    icon: FaIcon(FontAwesomeIcons.arrowLeft),
                  ),
                ),

                Text(
                  'Tracking Shipment',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 24,
          child: SafeArea(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Current Location'),
                    Text('Hunters Point, LA'),
                    SizedBox(height: 8),
                    Text('Status'),
                    Text('In Transit'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
