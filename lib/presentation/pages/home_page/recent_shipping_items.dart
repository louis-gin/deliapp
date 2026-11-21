import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/presentation/pages/home_page/shipping_item_card.dart';
import 'package:flutter/material.dart';

class RecentShippingItems extends StatefulWidget {
  const RecentShippingItems({super.key, required this.recentItems});

  @override
  State<RecentShippingItems> createState() => _RecentShippingItemsState();

  final List<Delivery> recentItems;
}

class _RecentShippingItemsState extends State<RecentShippingItems> {
  @override
  Widget build(BuildContext context) {
    final items = widget.recentItems;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Text(
          "Recent Shipment",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Column(
          children: items.map((w) => ShippingItemCard(delivery: w)).toList(),
        ),
      ],
    );
  }
}
