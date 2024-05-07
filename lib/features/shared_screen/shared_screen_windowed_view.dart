import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/features/shared_screen/shared_screen_windowed%20_view_landscape.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_window_mode.dart';
import 'package:flutter/material.dart';

class SharedScreenWindowed extends StatefulWidget {
  const SharedScreenWindowed({super.key});

  @override
  State<SharedScreenWindowed> createState() => _SharedScreenWindowedState();
}

class _SharedScreenWindowedState extends State<SharedScreenWindowed> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    var isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: windowCrossAxisSpacing,
        //childAspectRatio: (childAspectRatioWidth / childAspectRatioHeight),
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
              ? SharedWindowMode(
                  isFolder: data.data[index].isFolder,
                  title: data.data[index].title,
                  fileExtension: data.data[index].fileExtension,
                  modified: data.data[index].dateModified,
                  owner: data.data[index].owner,
                  isPortrait: isPortrait,
                )
              : SharedScreenWindowLandscape(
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
