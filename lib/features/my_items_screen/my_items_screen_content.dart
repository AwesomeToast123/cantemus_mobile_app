import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';

class MyItemsContent extends StatefulWidget {
  const MyItemsContent({super.key});

  @override
  State<MyItemsContent> createState() => _MyItemsContentState();
}

class _MyItemsContentState extends State<MyItemsContent> {
  TextEditingController myItemsSearch = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: gold),
      padding: const EdgeInsets.all(paddingHomeScreen),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SearchBarWidget(searchText: myItemsSearch),
            const Gap(gapBetweenHomeScreenWidget),
            Container(
              height: containerHeight,
              decoration: const BoxDecoration(
                color: white,
                borderRadius:
                    BorderRadius.all(Radius.circular(radiusCardFavorite)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    nameItemHeader,
                    style: TextStyle(
                      fontSize: eventNameFont,
                      color: brown,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(gapNameAndOwner),
                  Text(
                    ownerItemHeader,
                    style: TextStyle(
                      fontSize: eventNameFont,
                      color: brown,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Gap(gapBottomNavTop),
            const FavoriteItemCard(),
            const Gap(gapItemCardSeperator),
          ],
        ),
      ),
    );
  }
}
