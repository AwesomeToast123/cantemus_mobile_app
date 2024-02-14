import 'package:cantemus_mobile/widgets/universal_widgets/folder_file_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/creation_screens/create_piece_screen/create_piece.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';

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
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              SearchBarWidget(searchText: favoriteSearch),
              const Gap(gapBetweenHomeScreenWidget),
              const Gap(gapBottomNavTop),
              //const FavoriteItemCard(),
              const SizedBox(
                height: sizedBoxHeightToggle,
                width: sizedBoxWidthToggle,
                child: FileFolderNavigationWidget(
                  textStart: nameItemHeader,
                  textEnd: ownerItemHeader,
                ),
              ),
              const Gap(gapItemCardSeperator),
            ],
          ),
        ),
      ),
      floatingActionButton: SpeedDial(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusFloatingButton)),
        ),
        backgroundColor: brown,
        icon: FontAwesomeIcons.squarePlus,
        overlayColor: null,
        overlayOpacity: overlayOpacity,
        children: [
          SpeedDialChild(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateFolderScreen(),
              ),
            ),
            child: const Icon(
              FontAwesomeIcons.folder,
              color: brown,
            ),
            label: createFolderAppBar,
          ),
          SpeedDialChild(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePiece(),
              ),
            ),
            label: createPieceAppBar,
            child: const Icon(
              FontAwesomeIcons.squarePlus,
              color: brown,
            ),
          ),
        ],
      ),
    );
  }
}
