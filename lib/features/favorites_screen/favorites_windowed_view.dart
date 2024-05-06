import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_windowed_view_landscape.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_window_mode.dart';
import 'package:flutter/material.dart';

class FavoritesScreenWindow extends StatefulWidget {
  const FavoritesScreenWindow({super.key});

  @override
  State<FavoritesScreenWindow> createState() => _FavoritesScreenWindowState();
}

class _FavoritesScreenWindowState extends State<FavoritesScreenWindow> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    var isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing:
            isPortrait ? windowMainAxisSpacing : windowMainAxisSpacingLandscape,
        crossAxisCount:
            isPortrait ? windowCrossAxisCount : windowCrossAxisCountLandscape,
      ),
      itemCount: data.data.length,
      itemBuilder: (context, index) {
        return SizedBox(
          height:
              isPortrait ? sizedBoxWidthWindow : sizedBoxContainerWidthPortrait,
          width:
              isPortrait ? sizedBoxHeightWindow : sizedBoxStackHeightLandscape,
          child: isPortrait
              ? FavoritesWindowMode(
                  isFolder: data.data[index].isFolder,
                  title: data.data[index].title,
                  fileExtension: data.data[index].fileExtension,
                  modified: data.data[index].dateModified,
                  owner: data.data[index].owner,
                )
              : FavoritesWindowViewLandscape(
                  isFolder: data.data[index].isFolder,
                  title: data.data[index].title,
                  fileExtension: data.data[index].fileExtension,
                  modified: data.data[index].dateModified,
                  owner: data.data[index].owner,
                  isPortrait: isPortrait,
                ),
        );
      },
    );
  }
}
