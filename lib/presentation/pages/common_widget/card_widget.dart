import 'package:deliapp/presentation/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    super.key,
    required this.customWiget,
    this.backgroundColor,
  });

  final Widget customWiget;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SizedBox(
          width: double.infinity,
          child: Card(
            color: backgroundColor,
            child: Padding(
              padding: EdgeInsetsGeometry.all(15),
              child: customWiget,
            ),
          ),
        ),
      ),
    );
  }
}
