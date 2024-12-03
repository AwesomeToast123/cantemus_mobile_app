import 'dart:async';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/creation_feature/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_list.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_window.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/app_bar_widgets/search_bar_widget.dart';
import 'package:cantemus_mobile/widgets/button_sort_widget/button_sort.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/offline_notification_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FileExplorerScreen extends StatefulWidget {
  const FileExplorerScreen({
    this.eventResult,
    this.isConnected,
    this.searchedEvent,
    this.onSearchPokemon,
    this.onDeleteInput,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;
  final List<EventExtractModel>? searchedEvent;
  final Function(String)? onSearchPokemon;
  final VoidCallback? onDeleteInput;
  final bool? isConnected;

  @override
  State<FileExplorerScreen> createState() => _FileExplorerScreenState();
}

class _FileExplorerScreenState extends State<FileExplorerScreen> {
  TextEditingController sharedSearch = TextEditingController();

  List<bool> isSelect = [true, false];
  bool isEmpty = false;
  late bool isSearching = false;
  late Timer _debounce;

  @override
  void initState() {
    sharedSearch = TextEditingController();
    isSearching = false;
    super.initState();
  }

  @override
  void dispose() {
    _deleteSearchInput();
    _debounce.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      FileExplorerList(
        eventResult: widget.eventResult,
        isSearching: isSearching,
      ),
      FileExplorerScreenWindow(
        eventResult: widget.eventResult,
        isSearching: isSearching,
      ),
    ];

    return Scaffold(
      backgroundColor: gold,
      body: widget.isConnected == false
          ? const OfflineNotificationWidget()
          : SingleChildScrollView(
              child: Container(
                height: context.screenHeight,
                decoration: const BoxDecoration(color: gold),
                padding: const EdgeInsets.all(paddingHomeScreen),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SearchBarWidget(
                      searchText: sharedSearch,
                      onDeleteInput: _deleteSearchInput,
                      onSearchEvents: _searchEvent,
                    ),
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
                          selectedColor: white,
                          color: brown,
                          fillColor: brown,
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.bold),
                          renderBorder: true,
                          borderColor: brown,
                          borderRadius:
                              BorderRadius.circular(radiusToggleButton),
                          children: const [
                            Icon(FontAwesomeIcons.alignJustify),
                            Icon(FontAwesomeIcons.tableCells),
                          ],
                          onPressed: (int newIndex) {
                            setState(
                              () {
                                for (int index = zeroValue;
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
                      child: Center(
                        child: isEmpty == true
                            ? const FileEmptyScreen()
                            : screens[isSelect.indexOf(true)],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      floatingActionButton: const FloatingActionButtonWidget(
        icon: FontAwesomeIcons.squarePlus,
        function: CreateFolderScreen(),
        innerColor: gold,
      ),
    );
  }

  void _searchEvent(String text) {
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      widget.onSearchPokemon!(text);
      setState(() => isSearching = true);
    });
  }

  void _deleteSearchInput() {
    widget.onDeleteInput;
    sharedSearch.clear();
    setState(() => isSearching = false);
  }
}
