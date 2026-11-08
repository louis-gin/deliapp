import 'package:deliapp/pages/history_page/history_screen.dart';
import 'package:deliapp/pages/home_navbutton_section.dart';
import 'package:deliapp/pages/home_page/home_top_section.dart';
import 'package:deliapp/pages/promos_page/promos_screen.dart';
import 'package:deliapp/pages/home_page/recent_shipping_items.dart';
import 'package:deliapp/pages/home_page/shipping_item_card.dart';
import 'package:deliapp/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      body: Column(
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
          ShippingItemCard(),
          RecentShippingItems(),
        ],
      ),
    );
  }
}
