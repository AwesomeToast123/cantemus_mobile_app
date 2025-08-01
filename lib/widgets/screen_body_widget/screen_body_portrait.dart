import 'dart:async';

import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_connector.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_connector.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_connector.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/bottom_nav_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/bottom_modal_sheet.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ScreenBodyPortrait extends StatefulWidget {
  const ScreenBodyPortrait({
    required this.eventResult,
    required this.isGuest,
    this.hasFloatingButton = false,
    this.callback,
    super.key,
  });

  final bool hasFloatingButton;
  final VoidCallback? callback;
  final Async<List<EventExtractModel>> eventResult;
  final bool isGuest;

  @override
  State<ScreenBodyPortrait> createState() => _ScreenBodyPortraitState();
}

class _ScreenBodyPortraitState extends State<ScreenBodyPortrait> {
  int _selectedIndex = 0;
  String status = "";
  bool isConnected = true;
  late StreamSubscription connSub;
  late StreamSubscription internetSub;

  void checkConnectivity(List<ConnectivityResult> result) {
    switch (result) {
      case ConnectivityResult.mobile:
        setState(() {
          isConnected = true;
        });
        break;
      case ConnectivityResult.wifi:
        setState(() {
          isConnected = true;
        });
        break;
      default:
        setState(() {
          isConnected = false;
        });
     }
  }

  @override
  void initState() {
    super.initState();
    connSub = Connectivity().onConnectivityChanged.listen(checkConnectivity);
  }

  @override
  void dispose() {
    connSub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(

        backgroundColor: gold,
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(canvasColor: brown),
          child: BottomNavWidget(
            screenIndex: _selectedIndex,
            onItemTapped: _onItemTapped,
          ),
        ),
        appBar: AppBarWidget(
          headerText: headerTexts[_selectedIndex],
          isGuest: widget.isGuest,
        ),
        body: widget.eventResult.when(
          (data) {
            if (data.isEmpty) {
              final screens = [
                HomeScreenConnector(
                  isGuest: widget.isGuest,
                ),
                const SharedScreenConnector(),
                const FavoriteScreenConnector(),
                const EventsScreenConnector(),
                FileExplorerConnector(isConnected: isConnected),
              ];

              return SizedBox(
                height: context.screenHeight * screenHeightValue,
                child: GestureDetector(
                  child: screens[_selectedIndex],
                ),
              );
            }

            return ListView.builder(
              itemCount: itemCountScreenBody,
              itemBuilder: (context, index) {
                final screens = [
                  HomeScreenConnector(
                    isGuest: widget.isGuest,
                  ),
                  const SharedScreenConnector(),
                  const FavoriteScreenConnector(),
                  const EventsScreenConnector(),
                  FileExplorerConnector(isConnected: isConnected),
                ];

                return SizedBox(
                  height: context.screenHeight * screenHeightValue,
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: screens,
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (errorMessage) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => _showErrorMessageSnackBar(context, errorMessage));
            return const Center(
              child: Text(appIsOfflineText),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _displayBottomSheet(context),
          child: const Icon(
            FontAwesomeIcons.squarePlus,
            color: gold,
          ),
        ),
      ),
    );
  }

  final headerTexts = [
    homeHeaderText,
    sharedTopHeaderText,
    favoriteHeaderText,
    eventsHeaderText,
    fileExplorerText,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future _displayBottomSheet(BuildContext context) {
    return showModalBottomSheet(
        backgroundColor: white,
        context: context,
        builder: (context) {
          return Expanded(child: BottomModalSheet(context: context));
        });
  }
}

void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(errorMessage ?? blankText)),
  );
}
