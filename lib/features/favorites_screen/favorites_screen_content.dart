import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:opalit_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';

class FavoritesScreenContent extends StatefulWidget {
  const FavoritesScreenContent({super.key});

  @override
  State<FavoritesScreenContent> createState() => _FavoritesScreenContentState();
}

class _FavoritesScreenContentState extends State<FavoritesScreenContent> {
  TextEditingController favoriteSearch = TextEditingController();

  @override
  void dispose() {
    favoriteSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: gold),
      padding: const EdgeInsets.all(paddingHomeScreen),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SearchBarWidget(searchText: favoriteSearch),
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
