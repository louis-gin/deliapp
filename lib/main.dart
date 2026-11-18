import 'package:deliapp/presentation/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

Future<void> main() async {
  await dotenv.load();
  WidgetsBinding widgetsFlutterBinding =
      WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsFlutterBinding);
  // Pass your access token to MapboxOptions so you can load a map
  // String accessToken =
  //     "pk.eyJ1IjoiYXVuZzExMjIzMyIsImEiOiJjbXZucmsyeHQwbGNyMnpzYnFyMWdvb25oIn0.1xddKv7nMSebBYvxg8S98g";
  MapboxOptions.setAccessToken(dotenv.get("MAPBOX_ACCESS_TOKEN"));

  // Define the initial viewport for the map
  // final viewport = CameraViewportState(
  //   center: Point(coordinates: Position(-98.0, 39.5)),
  //   zoom: 2,
  //   bearing: 0,
  //   pitch: 0,
  // );
  runApp(ProviderScope(child: Myapp()));

  FlutterNativeSplash.remove();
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
