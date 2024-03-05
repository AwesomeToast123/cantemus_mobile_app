import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card_folder.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_list_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FavoritesViewList extends StatefulWidget {
  const FavoritesViewList({
    super.key,
  });

  @override
  State<FavoritesViewList> createState() => _FavoritesViewListState();
}

class _FavoritesViewListState extends State<FavoritesViewList> {
  TextEditingController sharedSearch = TextEditingController();

  List<bool> isSelect = [true, false];

  final screens = [
    const ListItemCard(),
    const FavoriteItemCardFolder(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: gold),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: paddingHorizontalToggle),
                  child: Text(
                    fileText,
                    style: TextStyle(fontSize: fontSizeToggle),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: paddingHorizontalToggle),
                  child: Text(
                    folderText,
                    style: TextStyle(fontSize: fontSizeToggle),
                  ),
                ),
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
