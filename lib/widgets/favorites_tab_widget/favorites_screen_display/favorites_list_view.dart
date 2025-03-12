import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/api/models/favorites/favorite_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_item_card.dart';
import 'package:cantemus_mobile/widgets/favorites_tab_widget/favorites_screen_display/favorites_empty.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FavoritesViewList extends StatefulWidget {
  const FavoritesViewList({
    required this.isSearching,
    this.eventResult,
    super.key,
  });

  final Async<List<FavoriteExtractModel>>? eventResult;
  final bool isSearching;

  @override
  State<FavoritesViewList> createState() => _FavoritesViewListState();
}

class _FavoritesViewListState extends State<FavoritesViewList> {
  TextEditingController sharedSearch = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: sizedBoxListHeight,
        child: widget.eventResult?.when(
          (data) {
            if (data.isEmpty) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FavoritesEmptyScreen(),
                  Gap(gapEmptyScreenAbove),
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: () async {},
              child:  ListView.builder(
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: sizedBoxListCardHeight,
                    child: FavoritesItemCard(
                      title: data[index].favoriteTitle,
                      dateModified: data[index].type,
                      eventUuid: data[index].uuid,
                    ),
                  );
                },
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
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
