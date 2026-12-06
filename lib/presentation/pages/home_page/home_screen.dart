import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/domain/model/location.dart';
import 'package:deliapp/domain/model/package.dart';
import 'package:deliapp/infrastructure/service/delivery_service.dart';
import 'package:deliapp/presentation/pages/home_page/current_shipping_items.dart';
import 'package:deliapp/presentation/pages/home_page/home_top_section.dart';
import 'package:deliapp/presentation/pages/home_page/recent_shipping_items.dart';
import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

List<Delivery> sampleData = [
  Delivery(
    orderId: "#434567",
    deliveryInstruction: "deliveryInstruction",
    deliveryLocation: Location(
      address: "Thu Nandar St",
      phoneNumber: "12345",
      latitude: 16.825395244231377,
      longitude: 96.19209492497447,
    ),
    pickupLocation: Location(
      address: "Bo Min Yaung St",
      phoneNumber: "34445",
      latitude: 16.869676066499864,
      longitude: 96.18605571736485,
    ),
    status: DeliveryStatus.orderPlaced,
    package: Package(
      packageType: 1,
      packageWeight: 3,
      packageDimension: Dimension(length: 1, width: 2, height: 3),
    ),
  ),
  Delivery(
    orderId: "#434567",
    deliveryInstruction: "deliveryInstruction out for delivery",
    deliveryLocation: Location(
      address: "Bandula St",
      phoneNumber: "497",
      latitude: 16.225395244231377,
      longitude: 96.66209492497447,
    ),
    pickupLocation: Location(
      address: "Yaung Yin Gyi",
      phoneNumber: "34445",
      latitude: 16.149676066499864,
      longitude: 96.41605571736485,
    ),
    status: DeliveryStatus.outForDelivery,
    package: Package(
      packageType: 1,
      packageWeight: 3,
      packageDimension: Dimension(length: 1, width: 2, height: 3),
    ),
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DeliveryService deliveryService = DeliveryService();

  List<Delivery> data = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDeliver();
  }

  Future<void> fetchDeliver() async {
    try {
      var result = await deliveryService.getDeliveryOrderHistory();

      await Future.delayed(Duration(seconds: 5));
      if (!mounted) return;

      setState(() {
        if (result?.isSuccess ?? false) {
          data = result?.deliveries ?? [];
        } else {
          data = [];
        }

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        data = [];

        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   home: Scaffold(
    //     body: Container(
    //       margin: EdgeInsets.only(top: 30, bottom: 30),
    //       child: _getSelectedPage(selectedIndex),
    //     ),
    //     bottomNavigationBar: HomeNavbuttonSection(selectedIndex: selectedIndex),
    //   ),
    // );

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomeTopSection(),
            SearchBar(
              leading: Icon(Icons.search),
              hintText: 'Search Shipping',
              shadowColor: WidgetStateProperty.all(Colors.white),
              backgroundColor: WidgetStateProperty.all(Colors.white),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () => context.go(AppRoute.bookdelivery),
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    // decoration: BoxDecoration(
                    //   color: Colors.blue,
                    //   borderRadius: BorderRadius.circular(8.0),
                    // ),
                    child: Column(
                      children: [
                        FaIcon(FontAwesomeIcons.accusoft),
                        Text("Send Package"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            isLoading
                ? ColoredBox(
                    color: Colors.white,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 12),
                          Text('Loading map...'),
                        ],
                      ),
                    ),
                  )
                : Column(
                    spacing: 20,
                    children: [
                      CurrentShippingItems(
                        currentDeliveries: data
                            .where(
                              (w) => w.status != DeliveryStatus.orderPlaced,
                            )
                            .toList(),
                      ),
                      RecentShippingItems(
                        recentItems: data
                            .where(
                              (w) => w.status == DeliveryStatus.orderPlaced,
                            )
                            .toList(),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
