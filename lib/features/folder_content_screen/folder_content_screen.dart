import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_list_view.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_window_view.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/button_sort.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FolderContentScreen extends StatefulWidget {
  const FolderContentScreen({
    required this.title,
    super.key,
  });

  final String title;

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
        appBar: AppBarWidget(headerText: widget.title),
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
