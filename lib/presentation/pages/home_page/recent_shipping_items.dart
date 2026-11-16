import 'package:deliapp/presentation/pages/home_page/shipping_item_card.dart';
import 'package:flutter/material.dart';

class RecentShippingItems extends StatefulWidget {
  const RecentShippingItems({super.key});

  @override
  State<RecentShippingItems> createState() => _RecentShippingItemsState();
}

class _RecentShippingItemsState extends State<RecentShippingItems> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text("Recent Shipping"), ShippingItemCard()],
    );
  }
}
