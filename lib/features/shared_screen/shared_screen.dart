import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/creation_screens/create_piece_screen/create_piece.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/favorite_item_card_folder.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/toggle_button_file_folder.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/toggle_button_viewer.dart';
import 'package:cantemus_mobile/widgets/event_widget/event_detail_widget/event_comment_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SharedScreen extends StatefulWidget {
  const SharedScreen({super.key});

  @override
  State<SharedScreen> createState() => _SharedScreenState();
}

class _SharedScreenState extends State<SharedScreen> {
  TextEditingController sharedSearch = TextEditingController();

  @override
  void dispose() {
    sharedSearch.dispose();
    super.dispose();
  }

  List<bool> isSelected = [true, false];
  List<bool> isSelectView = [true, false];

  final screens = [
    const FavoriteItemCard(),
    const FavoriteItemCardFolder(),
  ];

  final screenSelect = [
    const EventCommentCard(comment: "com", headerTitle: "ment"),
  ];

  final screensFab = [
    const CreatePiece(),
    const CreateFolderScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBarWidget(searchText: sharedSearch),
            const Gap(30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ToggleButtons(
                  isSelected: isSelected,
                  selectedColor: Colors.white,
                  color: brown,
                  fillColor: brown,
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                  renderBorder: true,
                  borderColor: brown,
                  borderRadius: BorderRadius.circular(radiusToggleButton),
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: paddingHorizontalToggle),
                      child: Text(
                        fileText,
                        style: TextStyle(fontSize: fontSizeToggle),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: paddingHorizontalToggle),
                      child: Text(
                        folderText,
                        style: TextStyle(fontSize: fontSizeToggle),
                      ),
                    ),
                  ],
                  onPressed: (int newIndex) {
                    setState(
                      () {
                        for (int index = 0;
                            index < isSelected.length;
                            index++) {
                          if (index == newIndex) {
                            isSelected[index] = true;
                          } else {
                            isSelected[index] = false;
                          }
                        }
                      },
                    );
                  },
                ),
                //ToggleButtonFileFolder(isSelect: isSelected),
                ToggleButtonViewer(isSelect: isSelectView),
              ],
            ),
            const Gap(gapToggleButtonsAndHeader),
            const FavoriteItemCardHeader(
              textStart: nameItemHeader,
              textEnd: sharedItemHeader,
            ),
            Expanded(
              child: screens[isSelected.indexOf(true)],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => screensFab[isSelected.indexOf(true)],
          ),
        ),
        child: const Icon(
          FontAwesomeIcons.squarePlus,
          color: white,
        ),
      ),
    );
  }
}
