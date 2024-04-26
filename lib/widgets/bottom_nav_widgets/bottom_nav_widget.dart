import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget({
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
        onTap: onItemTapped,
        currentIndex: screenIndex,
      ),
    );
  }
}
