import 'package:cantemus_mobile/features/favorites_screen/favorites_screen.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_window_mode.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesViewMode extends StatefulWidget {
  const FavoritesViewMode({
    super.key,
  });

  @override
  State<FavoritesViewMode> createState() => _FavoritesViewModeState();
}

class _FavoritesViewModeState extends State<FavoritesViewMode> {
  TextEditingController sharedSearch = TextEditingController();

  List<bool> isSelect = [true, false];

  final screens = [
    const FavoritesScreen(),
    const FavoritesScreenWindow(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBarWidget(searchText: sharedSearch),
            const Gap(30),
            ToggleButtons(
              isSelected: isSelect,
              selectedColor: Colors.white,
              color: brown,
              fillColor: brown,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
              renderBorder: true,
              borderColor: brown,
              borderRadius: BorderRadius.circular(radiusToggleButton),
              children: const [
                Icon(FontAwesomeIcons.alignJustify),
                Icon(FontAwesomeIcons.tableCells),
              ],
              onPressed: (int newIndex) {
                setState(
                  () {
                    for (int index = 0; index < isSelect.length; index++) {
                      if (index == newIndex) {
                        isSelect[index] = true;
                      } else {
                        isSelect[index] = false;
                      }
                    }
                  },
                );
              },
            ),
            const Gap(20),
            Expanded(child: screens[isSelect.indexOf(true)]),
          ],
        ),
      ),
    );
  }
}
