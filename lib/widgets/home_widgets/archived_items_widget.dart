import 'package:flutter/material.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/widgets/home_widgets/empty_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/sub_widgets/header_card.dart';

class ArchivedItemsWidget extends StatefulWidget {
  const ArchivedItemsWidget({super.key});

  @override
  State<ArchivedItemsWidget> createState() => _ArchivedItemsWidgetState();
}

class _ArchivedItemsWidgetState extends State<ArchivedItemsWidget> {
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        HeaderCardWidget(title: archivedItemsText, navigateScreen: (){}),
        const EmptyWidget(),
      ],
    );
  }
}
