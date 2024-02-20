import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/creation_screens/create_piece_screen/create_piece.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_window_mode.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  TextEditingController sharedSearch = TextEditingController();

  @override
  void dispose() {
    sharedSearch.dispose();
    super.dispose();
  }

  List<bool> isSelected = [true, false];
  List<bool> isSelectView = [true, false];

  final screens = [
    const FavoriteItemCard(),
    const FavoritesScreenWindow(),
  ];

  final screensFab = [
    const CreatePiece(),
    const CreateFolderScreen(),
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
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SearchBarWidget(searchText: sharedSearch),
              const Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ToggleButtons(
                    isSelected: isSelected,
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
                ],
              ),
              const Gap(gapToggleButtonsAndHeader),
              Expanded(child: screens[isSelected.indexOf(true)]),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CreateFolderScreen(),
          ),
        ),
        child: const Icon(
          FontAwesomeIcons.squarePlus,
          color: white,
        ),
      ),
    );
  }
}
