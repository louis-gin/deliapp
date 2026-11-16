import 'package:deliapp/presentation/pages/common_widget/app_bar_widget.dart';
import 'package:deliapp/presentation/pages/common_widget/card_widget.dart';
import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:riverpod/legacy.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Order Details",
        backRoute: AppRoute.trackingshipment,
      ),
      body: Column(
        children: [
          CardWidget(
            customWiget: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "#SG123456789",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    Text("Delivered"),
                  ],
                ),
                Text("Expected Delivery"),
                Text("Apr 25, 2:30 PM - 4:30 PM"),
              ],
            ),
          ),
          CardWidget(
            customWiget: Column(
              children: [
                Row(
                  children: [
                    FaIcon(FontAwesomeIcons.ticket),
                    SizedBox(width: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Order Placed"),
                        Text("Apr 25, 09:15 AM"),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    FaIcon(FontAwesomeIcons.ticket),
                    SizedBox(width: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Picked UP"), Text("Apr 25, 09:15 AM")],
                    ),
                  ],
                ),
                Row(
                  children: [
                    FaIcon(FontAwesomeIcons.ticket),
                    SizedBox(width: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Out for Delivery"),
                        Text("Apr 25, 09:15 AM"),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    FaIcon(FontAwesomeIcons.ticket),
                    SizedBox(width: 30),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Delivered"), Text("Apr 25, 09:15 AM")],
                    ),
                  ],
                ),
              ],
            ),
          ),
          CardWidget(
            customWiget: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    FaIcon(FontAwesomeIcons.boxesPacking),
                    Column(
                      children: [
                        Text("Package Information"),
                        Text("1.2 kg = 23 * 20 * 15 cm"),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("From"), Text("Amazon Store")],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("To"),
                    Text("123 Madison Ave"),
                    Text("New York, NY 10016"),
                  ],
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: Text("Need Help?"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum DeliveryStatus { order, pickup, outfordelivery, delivered }

class DeliveryStatusTheme {
  final String statusLabel;
  final String statusDateTime;
  final Color color;
  final IconData icon;

  DeliveryStatusTheme({
    required this.statusLabel,
    required this.statusDateTime,
    required this.color,
    required this.icon,
  });

  factory DeliveryStatusTheme.fromStatus(DeliveryStatus status) {
    switch (status) {
      case DeliveryStatus.order:
        return DeliveryStatusTheme(
          statusLabel: "statusLabel",
          statusDateTime: "statusDateTime",
          color: Colors.red,
          icon: Icons.abc,
        );

      case DeliveryStatus.pickup:
        return DeliveryStatusTheme(
          statusLabel: "statusLabel",
          statusDateTime: "statusDateTime",
          color: Colors.red,
          icon: Icons.abc,
        );

      case DeliveryStatus.outfordelivery:
        return DeliveryStatusTheme(
          statusLabel: "statusLabel",
          statusDateTime: "statusDateTime",
          color: Colors.red,
          icon: Icons.abc,
        );

      case DeliveryStatus.delivered:
        return DeliveryStatusTheme(
          statusLabel: "statusLabel",
          statusDateTime: "statusDateTime",
          color: Colors.red,
          icon: Icons.abc,
        );
    }
  }
}

final deliveryStatusProvider = StateProvider<DeliveryStatus>((ref) {
  return DeliveryStatus.order;
});
