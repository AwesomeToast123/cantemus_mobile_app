import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:opalit_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';

class SharedScreenContent extends StatefulWidget {
  const SharedScreenContent({super.key});

  @override
  State<SharedScreenContent> createState() => _SharedScreenContentState();
}

class _SharedScreenContentState extends State<SharedScreenContent> {
  TextEditingController sharedSearch = TextEditingController();

  @override
  void dispose() {
    sharedSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              SearchBarWidget(searchText: sharedSearch),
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
                      sharedItemHeader,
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => () {},
        foregroundColor: white,
        backgroundColor: brown,
        child: const Icon(FontAwesomeIcons.squarePlus),
      ),
    );
  }
}
