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
    return Container(
      decoration: const BoxDecoration(color: brown),
      child: NavigationRail(
        groupAlignment: groupAlignmentValue,
        backgroundColor: brown,
        indicatorColor: brown,
        selectedIndex: screenIndex,
        selectedIconTheme: const IconThemeData(color: brown),
        onDestinationSelected: onItemTapped,
        destinations: const <NavigationRailDestination>[
          NavigationRailDestination(
            icon: Icon(
              FontAwesomeIcons.house,
              color: white,
              size: iconSizeNavRail,
            ),
            label: Text(
              emptyLabel,
              style: TextStyle(
                color: brown,
              ),
            ),
          ),
          NavigationRailDestination(
            icon: Icon(
              FontAwesomeIcons.squareShareNodes,
              color: white,
              size: iconSizeNavRail,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.star,
              color: white,
              size: iconSizeNavRail,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.event,
              color: white,
              size: iconSizeNavRail,
            ),
            label: Text(emptyLabel),
          ),
          NavigationRailDestination(
            icon: Icon(
              Icons.folder_rounded,
              color: white,
              size: iconSizeNavRail,
            ),
            label: Text(emptyLabel),
          ),
        ],
      ),
    );
  }
}
