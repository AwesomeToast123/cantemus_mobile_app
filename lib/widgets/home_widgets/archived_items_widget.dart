import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/events_screen_connector.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/header_card.dart';

class ArchivedItemsWidget extends StatefulWidget {
  const ArchivedItemsWidget({
    this.eventDetails,
    this.isEmpty = true,
    super.key,
  });

  final EventExtractModel? eventDetails;
  final bool isEmpty;

  @override
  State<ArchivedItemsWidget> createState() => _ArchivedItemsWidgetState();
}

class _ArchivedItemsWidgetState extends State<ArchivedItemsWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeaderCardWidget(title: archivedItemsText, navigateScreen: () => const EventsScreenConnector()),
        widget.isEmpty ? const EmptyWidget() : const EmptyWidget(),
      ],
    );
  }
}
