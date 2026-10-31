import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // centerTitle: true,
      title: Text(title),
      leading: IconButton(
        onPressed: () => context.go("/home"),
        icon: FaIcon(FontAwesomeIcons.arrowLeft, color: Colors.black),
      ),
      actions: [
        IconButton(onPressed: null, icon: FaIcon(FontAwesomeIcons.info)),
      ],
    );
  }
}
