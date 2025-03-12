import 'package:cantemus_mobile/api/models/favorites/favorite_extract_model.dart';
import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_screen_display/favorites_empty.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_window_mode.dart';
import 'package:flutter/material.dart';

class FavoritesScreenWindow extends StatefulWidget {
  const FavoritesScreenWindow({
    this.eventResult,
    required this.isSearching,
    super.key,
  });

  final Async<List<FavoriteExtractModel>>? eventResult;
  final bool isSearching;

  @override
  State<FavoritesScreenWindow> createState() => _FavoritesScreenWindowState();
}

class _FavoritesScreenWindowState extends State<FavoritesScreenWindow> {
  final dataSample = ItemCardData();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight,
      child: SingleChildScrollView(
        child: SizedBox(
          height: context.screenHeight,
          child: widget.eventResult?.when(
            (data) {
              if (data.isEmpty) {
                return const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FavoritesEmptyScreen(),
                  ],
                );
              }
              return RefreshIndicator(
                onRefresh: () async {},
                child:  SizedBox(
                  height: context.screenHeight,
                  child: GridView.builder(
                    itemCount: data.length,
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: windowMainAxisSpacing,
                      crossAxisCount: windowCrossAxisCount,
                    ),
                    itemBuilder: (context, index) {
                      return SizedBox(
                        height: sizedBoxWidthWindow,
                        width: sizedBoxHeightWindow,
                        child: FavoritesWindowMode(
                          eventUuid: data[index].uuid,
                          title: data[index].favoriteTitle,
                          modified: data[index].type,
                          owner: data[index].uuid,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (errorMessage) {
              WidgetsBinding.instance.addPostFrameCallback(
                  (_) => _showErrorMessageSnackBar(context, errorMessage));
              return const Center(child: Text(blankText));
            },
          ),
        ),
      ),
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
