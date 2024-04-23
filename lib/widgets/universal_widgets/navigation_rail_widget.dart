import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NavigationRailWidget extends StatelessWidget {
  const NavigationRailWidget({
    required this.screenIndex,
    required this.onItemTapped,
    super.key,
  });

  final int screenIndex;
  final Function(int) onItemTapped;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: brown,
        focusColor: brown,
      ),
      child: NavigationRail(
        backgroundColor: brown,
        selectedIndex: screenIndex,
        onDestinationSelected: onItemTapped,
        destinations: const <NavigationRailDestination>[
          NavigationRailDestination(
            indicatorColor: brown,
            icon: Icon(
              FontAwesomeIcons.house,
              color: white,
              size: iconSizeBotNav,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              FontAwesomeIcons.squareShareNodes,
              color: white,
              size: iconSizeBotNav,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.star,
              color: white,
              size: iconSizeBotNav,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.event,
              color: white,
              size: iconSizeBotNav,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.folder_rounded,
              color: white,
              size: iconSizeBotNav,
            ),
            label: Text(emptyLabel),
          ),
        ],
        selectedIconTheme: IconThemeData(color: brown),
        unselectedIconTheme: IconThemeData(color: brown),
        selectedLabelTextStyle: TextStyle(color: brown),
      ),
    );
  }
}
