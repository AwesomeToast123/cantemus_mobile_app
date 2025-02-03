import 'dart:ffi';

import 'package:async_redux/async_redux.dart';
import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_item_card.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_screen_display/shared_empty.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SharedScreenList extends StatefulWidget {
  const SharedScreenList({
    this.eventResult,
    this.events,
    required this.onRefreshShared,
    this.isSearching,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;
  final List<EventExtractModel>? events;
  final Function()? onRefreshShared;
  final bool? isSearching;

  @override
  State<SharedScreenList> createState() => _SharedScreenListState();
}

class _SharedScreenListState extends State<SharedScreenList> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: sizedBoxListHeight * screenHeightValue,
        child: widget.eventResult?.when(
          (data) {
            if (data.isEmpty) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SharedEmptyScreen(),
                  Gap(gapEmptyScreenAbove),
                ],
              );
            }

            return RefreshIndicator(
                onRefresh: () async {
                  widget.onRefreshShared!();
                },
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final event = data[index];
                    return SizedBox(
                      height: sizedBoxListCardHeight,
                      child: SharedItemCard(
                        title: data[index].eventTitle,
                        dateModified: data[index].createAt,
                        owner: data[index].uuid,
                        eventUuid: data[index].uuid,
                        event: event,
                      ),
                    );
                  },
                ));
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

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      widget.eventResult;
    });
  }
}
