import 'package:flutter/material.dart';

class HomeTopSection extends StatefulWidget {
  const HomeTopSection({super.key});

  @override
  State<HomeTopSection> createState() => _HomeTopSectionState();
}

class _HomeTopSectionState extends State<HomeTopSection> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          child: Row(
            children: [
              IconButton(onPressed: null, icon: Icon(Icons.person)),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("Hey Leslie"), Text("Los Angeles")],
                ),
              ),
            ],
          ),
        ),
        IconButton(onPressed: null, icon: Icon(Icons.notifications)),
      ],
    );
  }
}
