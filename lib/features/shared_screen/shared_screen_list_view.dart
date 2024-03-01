import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_list_card.dart';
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
