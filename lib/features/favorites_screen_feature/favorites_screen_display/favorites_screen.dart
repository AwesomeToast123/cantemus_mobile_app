import 'dart:async';

import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/creation_feature/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorites_screen_display/favorites_empty.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorites_screen_display/favorites_list_view.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorites_screen_display/favorites_windowed_view.dart';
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

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    this.eventResult,
    this.isConnected,
    this.searchedEvent,
    this.onSearchPokemon,
    this.onDeleteInput,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;
  final List<EventExtractModel>? searchedEvent;
  final bool? isConnected;
  final Function(String)? onSearchPokemon;
  final VoidCallback? onDeleteInput;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  TextEditingController sharedSearch = TextEditingController();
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

  List<bool> isSelected = [true, false];
  bool isEmpty = false;

  @override
  Widget build(BuildContext context) {
    final screens = [
      FavoritesViewList(
        eventResult: widget.eventResult,
        isSearching: isSearching,
      ),
      FavoritesScreenWindow(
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SearchBarWidget(
                      searchText: sharedSearch,
                      onDeleteInput: _deleteSearchInput,
                      onSearchEvents: _searchEvent,
                    ),
                    const Gap(gapSharedScreenTop),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(
                          width: sizeBoxFilterSortWidth,
                          height: sizeBoxFilterSortHeight,
                          child: ButtonSortWidget(),
                        ),
                        ToggleButtons(
                          isSelected: isSelected,
                          selectedColor: Colors.white,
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
                      ],
                    ),
                    const Gap(gapToggleButtonsAndHeader),
                    Expanded(
                      child: Center(
                        child: isEmpty == true
                            ? const FavoritesEmptyScreen()
                            : screens[isSelected.indexOf(true)],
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
