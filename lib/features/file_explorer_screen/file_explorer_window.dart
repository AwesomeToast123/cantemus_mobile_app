import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_screen_window_mode.dart';
import 'package:flutter/material.dart';

class FileExplorerScreenWindow extends StatefulWidget {
  const FileExplorerScreenWindow({super.key});

  @override
  State<FileExplorerScreenWindow> createState() =>
      _FileExplorerScreenWindowState();
}

class _FileExplorerScreenWindowState extends State<FileExplorerScreenWindow> {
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
          child: ItemScreenWindow(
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
