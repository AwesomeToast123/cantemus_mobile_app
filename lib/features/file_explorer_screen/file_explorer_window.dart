import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_screen_window_mode.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_screen_window_sample.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerScreenWindow extends StatefulWidget {
  const FileExplorerScreenWindow({super.key});

  @override
  State<FileExplorerScreenWindow> createState() =>
      _FileExplorerScreenWindowState();
}

class _FileExplorerScreenWindowState extends State<FileExplorerScreenWindow> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: windowCrossAxisSpacing,
        mainAxisSpacing: windowMainAxisSpacing,
        crossAxisCount: windowCrossAxisCount,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return const SizedBox(
          height: sizedBoxWidthWindow,
          width: sizedBoxHeightWindow,
          child: ItemScreenWindow(),
        );
      },
    );
  }
}
