import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeNavbuttonSection extends StatelessWidget {
  const HomeNavbuttonSection({
    super.key,
    required this.selectedIndex,
    required this.shell,
  });

  final StatefulNavigationShell shell;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      // onDestinationSelected: (index) {
      //   switch (index) {
      //     case 1:
      //       context.go("/home");
      //       break;
      //     case 2:
      //       context.go("/track");
      //       break;
      //     case 3:
      //       context.go("/history");
      //       break;
      //     case 0:
      //       context.go("/promos");
      //       break;
      //     default:
      //       context.go("/home");
      //       break;
      //   }
      // },
      onDestinationSelected: (int newValue) {
        if (newValue == 1) {
          context.go('/track');
          return;
        }

        final branchIndex = newValue == 0 ? 0 : newValue - 1;
        shell.goBranch(
          branchIndex,
          initialLocation: branchIndex == shell.currentIndex,
        );
      },
      destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.track_changes), label: "Track"),
        NavigationDestination(icon: Icon(Icons.history), label: "History"),
        NavigationDestination(icon: Icon(Icons.discount), label: "Promos"),
      ],
    );
  }
}
