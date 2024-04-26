import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_item_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SharedScreenList extends StatefulWidget {
  const SharedScreenList({super.key});

  @override
  State<SharedScreenList> createState() => _SharedScreenListState();
}

class _SharedScreenListState extends State<SharedScreenList> {
  @override
  Widget build(BuildContext context) {
    var isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    return Scaffold(
      backgroundColor: gold,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(gapFavoriteCardSeparator),
            SizedBox(
              height: isPortrait
                  ? sizedBoxHeightToggle
                  : sizedBoxHeightLandscapeToggle,
              width: isPortrait
                  ? sizedBoxWidthToggle
                  : sizedBoxWidthLandscapeToggle,
              child: const SharedItemCard(),
            ),
          ],
        ),
      ),
    );
  }
}
