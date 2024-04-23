import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/navigation_rail_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ScreenBodyLandscape extends StatefulWidget {
  const ScreenBodyLandscape({super.key});

  @override
  State<ScreenBodyLandscape> createState() => _ScreenBodyLandscapeState();
}

class _ScreenBodyLandscapeState extends State<ScreenBodyLandscape> {
  int _selectedIndex = 0;
  final screens = [];

  final headerTexts = [
    homeHeaderText,
    sharedHeaderText,
    favoriteHeaderText,
    eventsHeaderText,
    fileExplorerText,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: gold,
        body: Row(
          children: [
            NavigationRailWidget(
              screenIndex: _selectedIndex,
              onItemTapped: _onItemTapped,
            ),
            const Column(
              children: [
                Text("This is a body screen"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
