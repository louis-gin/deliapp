import 'package:deliapp/pages/home_page/shipping_item_card.dart';
import 'package:deliapp/pages/trackorder_page/location_route_map.dart';
import 'package:deliapp/routing/app_route.dart';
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            ShippingItemCard(),
            Padding(
              // height: 100,
              padding: EdgeInsetsGeometry.all(5),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 400),
                child: SizedBox(
                  width: double.infinity,
                  child: Card(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Delivery Address"),
                          Text(
                            widget.destinationAddress ??
                                (destination == null
                                    ? 'No shipment destination supplied'
                                    : 'Shipment destination shown on map'),
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                              ),
                              onPressed: () => context.go(AppRoute.orderdetail),
                              child: Text("View Details"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red),
                ),
                child: startPoint != null && destination != null
                    ? LocationRouteMap(
                        startPoint: startPoint!,
                        destination: destination!,
                      )
                    : const Center(
                        child: Text(
                          'Provide shipment start and destination locations to show the route.',
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
