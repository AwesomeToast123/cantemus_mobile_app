import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_empty.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_list_view.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_windowed_view.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_landscape.dart';
import 'package:cantemus_mobile/widgets/button_sort_widget/button_sort_landscape.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesScreenLandscape extends StatefulWidget {
  const FavoritesScreenLandscape({super.key});

  @override
  State<FavoritesScreenLandscape> createState() =>
      _FavoritesScreenLandscapeState();
}

class _FavoritesScreenLandscapeState extends State<FavoritesScreenLandscape> {
  TextEditingController favoritesSearch = TextEditingController();
  List<bool> isSelected = [true, false];
  bool isEmpty = false;

  @override
  void dispose() {
    favoritesSearch.dispose();
    super.dispose();
  }

  final screens = [
    const FavoritesViewList(),
    const FavoritesScreenWindow(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(color: gold),
          padding: const EdgeInsets.all(paddingHomeScreen),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SearchBarLandscape(),
              const Gap(gapSharedScreenTop),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: buttonSortLandscapeSizeWidth,
                    height: buttonSortLandscapeSizeHeight,
                    child: ButtonSortLandscapeWidget(),
                  ),
                  Wrap(
                    children: [
                      SizedBox(
                        height: toggleButtonLandscapeSizeHeight,
                        width: toggleButtonLandscapeSizeWidth,
                        child: ToggleButtons(
                          isSelected: isSelected,
                          selectedColor: Colors.white,
                          color: brown,
                          fillColor: brown,
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.bold),
                          renderBorder: true,
                          borderColor: brown,
                          borderRadius: BorderRadius.circular(
                              toggleButtonLandscapeRadius),
                          children: const [
                            Icon(
                              FontAwesomeIcons.alignJustify,
                              size: toggleLandscapeIconSize,
                            ),
                            Icon(
                              FontAwesomeIcons.tableCells,
                              size: toggleLandscapeIconSize,
                            ),
                          ],
                          onPressed: (int newIndex) {
                            setState(
                              () {
                                for (int index = 0;
                                    index < isSelected.length;
                                    index++) {
                                  if (index == newIndex) {
                                    isSelected[index] = true;
                                  } else {
                                    isSelected[index] = false;
                                  }
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Gap(gapToggleButtonsAndHeader),
              Expanded(
                child: Center(
                  child: isEmpty == true
                      ? const FavoritesEmptyScreen()
                      : screens[isSelected.indexOf(true)],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: const FloatingActionButtonWidget(
        icon: FontAwesomeIcons.squarePlus,
        function: CreateFolderScreen(),
        innerColor: gold,
      ),
    );
  }
}
