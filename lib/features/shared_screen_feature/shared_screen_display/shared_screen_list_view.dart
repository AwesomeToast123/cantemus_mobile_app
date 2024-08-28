import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_item_card.dart';
import 'package:flutter/material.dart';

class SharedScreenList extends StatefulWidget {
  const SharedScreenList({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  State<SharedScreenList> createState() => _SharedScreenListState();
}

class _SharedScreenListState extends State<SharedScreenList> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: sizedBoxListHeight,
        child: widget.eventResult?.when(
          (data) => Column(
            children: [
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: sizedBoxListCardHeight,
                      child: SharedItemCard(
                        title: data[index].eventTitle,
                        dateModified: data[index].createAt,
                        owner: data[index].uuid,
                      ),
                    );
                  }),
            ],
          ),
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
