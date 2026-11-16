import 'package:deliapp/presentation/pages/common_widget/card_widget.dart';
import 'package:deliapp/presentation/pages/home_page/shipping_item_card.dart';
import 'package:deliapp/presentation/pages/trackorder_page/location_route_map.dart';
import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:deliapp/presentation/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class ShippmentTrackingScreen extends StatefulWidget {
  const ShippmentTrackingScreen({super.key, this.destinationAddress});

  final String? destinationAddress;

  @override
  State<ShippmentTrackingScreen> createState() =>
      _ShippmentTrackingScreenState();
}

class _ShippmentTrackingScreenState extends State<ShippmentTrackingScreen> {
  Point? startPoint = Point(
    coordinates: Position(96.18593915754325, 16.897623269172907),
  );
  Point? destination = Point(
    coordinates: Position(96.19209183245094, 16.82537877421019),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // centerTitle: true,
        title: Text("Track Order"),
        leading: IconButton(
          onPressed: () => context.go(AppRoute.home),
          icon: FaIcon(FontAwesomeIcons.arrowLeft, color: Colors.black),
        ),
        actions: [
          IconButton(onPressed: null, icon: FaIcon(FontAwesomeIcons.info)),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            children: [
              CardWidget(
                customWiget: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.add_box),
                        Column(
                          children: [
                            Text("In Transit"),
                            Text("Arriving in 2 hours"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // CardWidget(
              //   customWiget: SizedBox(
              //     width: double.infinity,
              //     height: 300,
              //     child: Container(
              //       decoration: BoxDecoration(
              //         border: Border.all(color: Colors.red),
              //       ),
              //       child: startPoint != null && destination != null
              //           ? LocationRouteMap(
              //               startPoint: startPoint!,
              //               destination: destination!,
              //             )
              //           : const Center(
              //               child: Text(
              //                 'Provide shipment start and destination locations to show the route.',
              //               ),
              //             ),
              //     ),
              //   ),
              // ),
              CardWidget(
                customWiget: Column(
                  children: [
                    Text("Delivery Address"),
                    Column(
                      children: [
                        Text("123 Maddison Ave"),
                        Text("New York, NY 10016"),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Estimated Delivery"),
                        Text("Today, 2:30 PM - 4:30 PM"),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("View Details"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
