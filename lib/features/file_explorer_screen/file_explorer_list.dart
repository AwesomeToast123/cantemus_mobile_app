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
  TextEditingController sharedSearch = TextEditingController();

  List<bool> isFolderList = [true, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          const FavoriteItemCardHeader(
            textStart: nameItemHeader,
            textEnd: ownerItemHeader,
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: itemCountPlaceHolderValue,
              itemBuilder: (BuildContext context, int index) {
                return const Column(
                  children: [
                    Gap(gapFavoriteCardSeparator),
                    SizedBox(
                      height: sizedBoxHeightToggle,
                      width: sizedBoxWidthToggle,
                      child: ListItemCard(),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
