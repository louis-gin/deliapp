import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/presentation/pages/common_widget/card_widget.dart';
import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:deliapp/presentation/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShippingItemCard extends StatefulWidget {
  const ShippingItemCard({super.key, required this.delivery});
  final Delivery delivery;
  @override
  State<ShippingItemCard> createState() => _ShippingItemCardState();
}

Widget childWiget(Delivery item) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  spacing: 20,
  children: [
    Text(
      "#${item.orderId}",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        Text("Current Location"),
        Row(
          spacing: 3,
          children: [
            Icon(Icons.location_city),
            Text(
              "Hunters Point, LA",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),
      ],
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        Text("Status"),
        Row(
          spacing: 10,
          children: [
            Icon(Icons.transcribe),
            Text(
              "In Transit",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _ShippingItemCardState extends State<ShippingItemCard> {
  @override
  Widget build(BuildContext context) {
    final item = widget.delivery;
    return GestureDetector(
      onTap: () {
        context.pushNamed(AppRoute.trackingshipment);
      },
      child: CardWidget(
        backgroundColor: item.status != DeliveryStatus.orderPlaced
            ? AppColors.yellow
            : AppColors.ogrey,
        customWiget: childWiget(item),
      ),
    );
  }
}
