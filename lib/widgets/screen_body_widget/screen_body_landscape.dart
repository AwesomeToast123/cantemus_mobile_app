import 'package:cantemus_mobile/features/events_screen/event_list_screen/events_list_screen.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_landscape.dart';
import 'package:cantemus_mobile/features/file_explorer_screen/file_explorer_screen.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen_landscape.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/navigation_rail_widget.dart';
import 'package:flutter/material.dart';

class ScreenBodyLandscape extends StatefulWidget {
  const ScreenBodyLandscape({super.key});

  @override
  State<ScreenBodyLandscape> createState() => _ScreenBodyLandscapeState();
}

class _ScreenBodyLandscapeState extends State<ScreenBodyLandscape> {
  int _selectedIndex = 0;

  final screens = [
    const HomeScreen(),
    const SharedScreenLandscape(),
    const FavoritesScreenLandscape(),
    const EventsScreen(),
    const FileExplorerScreen(),
  ];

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
            Expanded(
              child: screens[_selectedIndex],
            ),
          ],
        ),
      ),
    );
  }
}
