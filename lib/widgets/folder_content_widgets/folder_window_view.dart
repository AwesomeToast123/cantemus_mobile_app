import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_screen_window_folder.dart';
import 'package:flutter/material.dart';

class FolderWindowView extends StatefulWidget {
  const FolderWindowView({super.key});

  @override
  State<FolderWindowView> createState() => _FolderWindowViewState();
}

class _FolderWindowViewState extends State<FolderWindowView> {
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
      itemCount: data.dataSampleFolder.length,
      itemBuilder: (context, index) {
        return SizedBox(
          height: sizedBoxWidthWindow,
          width: sizedBoxHeightWindow,
          child: ItemScreenWindowFolder(
            isFolder: data.dataSampleFolder[index].isFolder,
            title: data.dataSampleFolder[index].title,
            fileExtension: data.dataSampleFolder[index].fileExtension,
            modified: data.dataSampleFolder[index].dateModified,
            owner: data.dataSampleFolder[index].owner,
            eventUuid: "",
          ),
        );
      },
    );
  }
}
