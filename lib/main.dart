import 'package:deliapp/pages/home_page/home_screen.dart';
import 'package:deliapp/pages/home_page/shipping_item_card.dart';
import 'package:deliapp/pages/splash_screen.dart';
import 'package:deliapp/pages/startup_screen.dart';
import 'package:deliapp/routing/app_router.dart';
import 'package:deliapp/theme/app_theme.dart';
import 'package:deliapp/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Pass your access token to MapboxOptions so you can load a map
  String accessToken =
      "pk.eyJ1IjoiYXVuZzExMjIzMyIsImEiOiJjbXZucmsyeHQwbGNyMnpzYnFyMWdvb25oIn0.1xddKv7nMSebBYvxg8S98g";
  MapboxOptions.setAccessToken(accessToken);

  // Define the initial viewport for the map
  // final viewport = CameraViewportState(
  //   center: Point(coordinates: Position(-98.0, 39.5)),
  //   zoom: 2,
  //   bearing: 0,
  //   pitch: 0,
  // );
  runApp(Myapp());
  // runApp(MaterialApp(home: MapWidget(viewport: viewport))));
  // runApp(MaterialApp(home: MapWidget(viewport: viewport)));
}

class Myapp extends StatelessWidget {
  Myapp({super.key});

  final GoRouter _router = router();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router);
    // return StartupScreen();
  }
}
