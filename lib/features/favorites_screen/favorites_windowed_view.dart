import 'package:cantemus_mobile/data/item_card_data.dart';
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
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: windowCrossAxisSpacing,
        mainAxisSpacing: windowMainAxisSpacing,
        crossAxisCount: windowCrossAxisCount,
      ),
      itemCount: data.data.length,
      itemBuilder: (context, index) {
        return SizedBox(
          height: sizedBoxWidthWindow,
          width: sizedBoxHeightWindow,
          child: FavoritesWindowMode(
            isFolder: data.data[index].isFolder,
            title: data.data[index].title,
            fileExtension: data.data[index].fileExtension,
            modified: data.data[index].dateModified,
            owner: data.data[index].owner,
          ),
        );
      },
    );
  }
}
