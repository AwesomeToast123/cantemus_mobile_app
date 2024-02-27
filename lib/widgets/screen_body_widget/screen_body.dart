import 'package:cantemus_mobile/features/file_explorer_screen/file_explorer_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list.dart';
import 'package:cantemus_mobile/features/events_screen/event_list_screen/events_list_screen.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_screen.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_content.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ScreenBody extends StatefulWidget {
  const ScreenBody({
    this.hasFloatingButton = false,
    this.callback,
    super.key,
  });

  final bool hasFloatingButton;
  final VoidCallback? callback;

  @override
  State<ScreenBody> createState() => _ScreenBodyState();
}

class _ScreenBodyState extends State<ScreenBody> {
  int _selectedIndex = selectIndexValue;
  final screens = [
    const HomeScreenContent(),
    const SharedScreen(),
    const FavoritesScreen(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: elevationShadowButton,
        backgroundColor: gold,
        automaticallyImplyLeading: false,
        title: Text(
          headerTexts[_selectedIndex],
          style: const TextStyle(
            color: grey,
            fontSize: fontSizeHeader,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: paddingValueSeperate),
            child: IconButton(
              icon: const Icon(
                FontAwesomeIcons.rocketchat,
                color: brown,
                size: iconSizeAppBar,
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatRoomList()),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: paddingValueSeperate),
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              ),
              child: const CircleAvatar(backgroundColor: brown),
            ),
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: brown,
        ),
        child: BottomNavigationBar(
          unselectedLabelStyle: const TextStyle(
            color: Colors.white,
            fontSize: fontSizeLabelStyle,
          ),
          fixedColor: white,
          backgroundColor: brown,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(
                FontAwesomeIcons.house,
                color: white,
                size: iconSizeBotNav,
              ),
              label: emptyLabel,
            ),
            BottomNavigationBarItem(
              icon: Icon(
                FontAwesomeIcons.squareShareNodes,
                color: white,
                size: iconSizeBotNav,
              ),
              label: emptyLabel,
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.star,
                color: white,
                size: iconSizeBotNav,
              ),
              label: emptyLabel,
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.event,
                color: white,
                size: iconSizeBotNav,
              ),
              label: emptyLabel,
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.folder_rounded,
                color: white,
                size: iconSizeBotNav,
              ),
              label: emptyLabel,
            ),
          ],
          onTap: (index) => setState(() => _selectedIndex = index),
          currentIndex: _selectedIndex,
        ),
      ),
    );
  }
}
