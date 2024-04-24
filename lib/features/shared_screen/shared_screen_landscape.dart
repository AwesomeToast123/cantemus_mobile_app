import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_landscape.dart';
import 'package:flutter/material.dart';

class SharedScreenLandscape extends StatefulWidget {
  const SharedScreenLandscape({super.key});

  @override
  State<SharedScreenLandscape> createState() => _SharedScreenLandscapeState();
}

class _SharedScreenLandscapeState extends State<SharedScreenLandscape> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.all(paddingHomeScreen),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  SearchBarLandscape(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
