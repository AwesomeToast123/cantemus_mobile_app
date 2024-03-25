import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/shared_item_card.dart';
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
    return const Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          Gap(gapFavoriteCardSeparator),
          SizedBox(
            height: sizedBoxHeightToggle,
            width: sizedBoxWidthToggle,
            child: SharedItemCard(),
          ),
        ],
      ),
    );
  }
}
