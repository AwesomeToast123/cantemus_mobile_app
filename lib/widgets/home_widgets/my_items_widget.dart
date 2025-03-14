import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/my_items_feature/my_items_screen.dart';
import 'package:cantemus_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/header_card.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/my_item_card_display.dart';

class MyItemsWidget extends StatefulWidget {
  const MyItemsWidget({
    this.eventDetails,
    required this.isEmpty,
    super.key,
  });

  final EventExtractModel? eventDetails;
  final bool isEmpty;

  @override
  State<MyItemsWidget> createState() => _MyItemsWidgetState();
}

class _MyItemsWidgetState extends State<MyItemsWidget> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeaderCardWidget(
          title: myItemsText,
          navigateScreen: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyItemsScreen()),
          ),
        ),
        widget.isEmpty
            ? const EmptyWidget()
            : MyItemsCardDisplay(
                eventTitle: widget.eventDetails!.eventTitle,
                eventDateBegin: widget.eventDetails!.beginAtEvent,
              ),
         ],
     );
  }
}
