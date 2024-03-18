import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_list_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerList extends StatefulWidget {
  const FileExplorerList({super.key});

  @override
  State<FileExplorerList> createState() => _FileExplorerListState();
}

class _FileExplorerListState extends State<FileExplorerList> {

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          FavoriteItemCardHeader(
            textStart: nameItemHeader,
            textEnd: ownerItemHeader,
          ),
          Expanded(
            child: Column(
              children: [
                Gap(gapFavoriteCardSeparator),
                SizedBox(
                  height: sizedBoxHeightToggle,
                  width: sizedBoxWidthToggle,
                  child: ListItemCard(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
