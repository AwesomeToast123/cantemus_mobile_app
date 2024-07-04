import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_screen_window_mode.dart';
import 'package:flutter/material.dart';

class FileExplorerScreenWindow extends StatefulWidget {
  const FileExplorerScreenWindow({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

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
      itemCount: 1,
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
