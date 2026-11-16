import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key, required this.title, required this.backRoute});

  final String title;
  final String backRoute;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // centerTitle: true,
      title: Text(title),
      leading: IconButton(
        onPressed: () => context.push(backRoute),
        icon: FaIcon(FontAwesomeIcons.arrowLeft, color: Colors.black),
      ),
      actions: [
        IconButton(onPressed: null, icon: FaIcon(FontAwesomeIcons.info)),
      ],
    );
  }
}
