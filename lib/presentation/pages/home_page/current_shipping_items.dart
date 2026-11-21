import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/presentation/pages/home_page/shipping_item_card.dart';
import 'package:flutter/material.dart';

class CurrentShippingItems extends StatelessWidget {
  const CurrentShippingItems({super.key, required this.currentDeliveries});
  final List<Delivery> currentDeliveries;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          "Current Shipment",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Column(
          children: currentDeliveries
              .map((w) => ShippingItemCard(delivery: w))
              .toList(),
        ),
      ],
    );
  }
}
