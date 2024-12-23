import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_list_card_folder.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FolderListView extends StatefulWidget {
  const FolderListView({super.key});

  @override
  State<FolderListView> createState() => _FolderListViewState();
}

class _FolderListViewState extends State<FolderListView> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          Gap(gapFavoriteCardSeparator),
          SizedBox(
            height: sizedBoxHeightToggle,
            width: sizedBoxWidthToggle,
            child: ListItemCardFolder(eventUuid: '',),
          ),
        ],
      ),
    );
  }
}
