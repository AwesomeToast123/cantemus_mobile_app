import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list.dart';
import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_list_view.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_window_view.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/button_sort.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FolderContentScreen extends StatefulWidget {
  const FolderContentScreen({super.key});

  @override
  State<FolderContentScreen> createState() => _FolderContentScreenState();
}

class _FolderContentScreenState extends State<FolderContentScreen> {
  TextEditingController sharedSearch = TextEditingController();

  @override
  void dispose() {
    sharedSearch.dispose();
    super.dispose();
  }

  final screens = [
    const FolderListView(),
    const FolderWindowView(),
  ];

  List<bool> isSelect = [true, false];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: elevationShadowButton,
          backgroundColor: gold,
          automaticallyImplyLeading: false,
          title: const Text(
            "Some Text",
            style: TextStyle(
              color: grey,
              fontSize: fontSizeHeader,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: paddingValueSeperate),
              child: IconButton(
                icon: const Icon(
                  FontAwesomeIcons.rocketchat,
                  color: brown,
                  size: iconSizeAppBar,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatRoomList()),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: paddingValueSeperate),
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProfileScreen()),
                ),
                child: const CircleAvatar(backgroundColor: brown),
              ),
            ),
          ],
        ),
        backgroundColor: gold,
        body: Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(color: gold),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SearchBarWidget(searchText: sharedSearch),
              const Gap(gapFileExplorerScreenTop),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: sizeBoxFilterSortWidth,
                    height: sizeBoxFilterSortHeight,
                    child: ButtonSortWidget(),
                  ),
                  ToggleButtons(
                    isSelected: isSelect,
                    selectedColor: Colors.white,
                    color: brown,
                    fillColor: brown,
                    textStyle: const TextStyle(fontWeight: FontWeight.bold),
                    renderBorder: true,
                    borderColor: brown,
                    borderRadius: BorderRadius.circular(radiusToggleButton),
                    children: const [
                      Icon(FontAwesomeIcons.alignJustify),
                      Icon(FontAwesomeIcons.tableCells),
                    ],
                    onPressed: (int newIndex) {
                      setState(
                        () {
                          for (int index = 0;
                              index < isSelect.length;
                              index++) {
                            if (index == newIndex) {
                              isSelect[index] = true;
                            } else {
                              isSelect[index] = false;
                            }
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
              const Gap(gapToggleButtonsAndHeader),
              Expanded(
                child: screens[isSelect.indexOf(true)],
              ),
            ],
          ),
        ),
        floatingActionButton: const FloatingActionButtonWidget(
          icon: FontAwesomeIcons.squarePlus,
          function: CreateFolderScreen(),
          innerColor: gold,
        ),
      ),
    );
  }
}
