import 'package:deliapp/model/item.dart';
import 'package:deliapp/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class ShippingItemCard extends StatefulWidget {
  const ShippingItemCard({super.key});

  @override
  State<ShippingItemCard> createState() => _ShippingItemCardState();
}

class _ShippingItemCardState extends State<ShippingItemCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      // height: 100,
      padding: EdgeInsetsGeometry.all(5),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 400),
        child: SizedBox(
          width: double.infinity,
          child: Card(
            color: AppColors.yellow,
            child: Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Current Tracking"), Text("#H123123123")],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Current Location"),
                        Text("Hunters Point, LA"),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Status"), Text("In Status")],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
