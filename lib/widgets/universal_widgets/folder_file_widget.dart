import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card_folder.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileFolderNavigationWidget extends StatefulWidget {
  const FileFolderNavigationWidget({
    required this.textStart,
    required this.textEnd,
    super.key,
  });

  final String textStart;
  final String textEnd;

  @override
  State<FileFolderNavigationWidget> createState() =>
      _FileFolderNavigationWidgetState();
}

class _FileFolderNavigationWidgetState
    extends State<FileFolderNavigationWidget> {
  List<bool> isSelected = [true, false];

  final screens = [
    const FavoriteItemCard(),
    const FavoriteItemCardFolder(),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ToggleButtons(
          isSelected: isSelected,
          selectedColor: Colors.white,
          color: brown,
          fillColor: brown,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          renderBorder: true,
          borderColor: brown,
          borderWidth: borderWidthToggle,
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
                for (int index = 0; index < isSelected.length; index++) {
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
        const Gap(15),
        FavoriteItemCardHeader(
            textStart: widget.textStart, textEnd: widget.textEnd),
        Expanded(
          child: screens[isSelected.indexOf(true)],
        ),
      ],
    );
  }
}
