import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/listview_cards_widgets/item_list_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerList extends StatefulWidget {
  const FileExplorerList({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  State<FileExplorerList> createState() => _FileExplorerListState();
}

class _FileExplorerListState extends State<FileExplorerList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          const Gap(gapFavoriteCardSeparator),
          SizedBox(
            height: sizedBoxHeightToggle,
            width: sizedBoxWidthToggle,
            child: ListItemCard(eventResult: widget.eventResult),
          ),
        ],
      ),
    );
  }
}
