import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:cantemus_mobile/widgets/home_widgets/sub_widgets/header_card.dart';

class ArchivedItemsWidget extends StatefulWidget {
  const ArchivedItemsWidget({super.key});

  @override
  State<ArchivedItemsWidget> createState() => _ArchivedItemsWidgetState();
}

class _ArchivedItemsWidgetState extends State<ArchivedItemsWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          HeaderCardWidget(title: archivedItemsText, navigateScreen: () {}),
          const EmptyWidget(),
        ],
      ),
    );
  }
}
