import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:cantemus_mobile/features/favorites_screen_feature/favorite_screen_connector.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_connector.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/bottom_nav_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/home_screen/home_screen_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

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

  final headerTexts = [
    homeHeaderText,
    sharedHeaderText,
    favoriteHeaderText,
    eventsHeaderText,
    fileExplorerText,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            return  ListView.builder(
              itemCount: itemCountScreenBody,
              itemBuilder: (context, index) {
                //final eventDetail = data[index];
                final screens = [
                  HomeScreenContent(
                    isGuest: widget.isGuest,
                  ),
                  const SharedScreenConnector(),
                  const FavoriteScreenConnector(),
                  const EventsScreenConnector(),
                  const FileExplorerConnector(),
                ];
                return SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: GestureDetector(
                    child: screens[_selectedIndex],
                  ),
                );
              },
            );
          }
          return ListView.builder(
            itemCount: itemCountScreenBody,
            itemBuilder: (context, index) {
              final eventDetail = data[index];
              final screens = [
                HomeScreenContent(
                  extractModel: eventDetail,
                  isGuest: widget.isGuest,
                ),
                const SharedScreenConnector(),
                const FavoriteScreenConnector(),
                const EventsScreenConnector(),
                const FileExplorerConnector(),
              ];
              return SizedBox(
                height: MediaQuery.of(context).size.height,
                child: GestureDetector(
                  child: screens[_selectedIndex],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackbar(context, errorMessage));
          return const Center(
            child: Text(appIsOfflineText),
          );
        },
      ),
    );
  }
}

void _showErrorMessageSnackbar(BuildContext context, String? errorMessage) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(errorMessage ?? blankText)),
  );
}
