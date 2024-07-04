import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_item_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FavoritesViewList extends StatefulWidget {
  const FavoritesViewList({
    super.key,
  });

  @override
  State<FavoritesViewList> createState() => _FavoritesViewListState();
}

class _FavoritesViewListState extends State<FavoritesViewList> {
  TextEditingController sharedSearch = TextEditingController();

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
              child: const FavoritesItemCard(),
            ),
          ],
        ),
      ),
    );
  }
}
