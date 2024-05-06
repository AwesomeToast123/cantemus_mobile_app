import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_portrait.dart';
import 'package:cantemus_mobile/features/file_explorer_screen/file_explorer_screen.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen_portrait.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/bottom_nav_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/events_screen/event_list_screen/events_list_screen.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ScreenBodyPortrait extends StatefulWidget {
  const ScreenBodyPortrait({
    this.hasFloatingButton = false,
    this.callback,
    super.key,
  });

  final bool hasFloatingButton;
  final VoidCallback? callback;

  @override
  State<ScreenBodyPortrait> createState() => _ScreenBodyPortraitState();
}

class _ScreenBodyPortraitState extends State<ScreenBodyPortrait> {
  int _selectedIndex = 0;

  final screens = [
    const HomeScreenContent(),
    const SharedScreenPortrait(),
    const FavoritesScreenPortrait(),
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
    return Scaffold(
      appBar: AppBarWidget(headerText: headerTexts[_selectedIndex]),
      body: screens[_selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: brown),
        child: BottomNavWidget(
          screenIndex: _selectedIndex,
          onItemTapped: _onItemTapped,
        ),
      ),
    );
  }
}
