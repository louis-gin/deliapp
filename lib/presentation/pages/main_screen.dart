import 'package:deliapp/presentation/pages/home_navbutton_section.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell shell;
  const MainScreen({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: HomeNavbuttonSection(
        selectedIndex: shell.currentIndex,
        shell: shell,
      ),
    );
  }
}
