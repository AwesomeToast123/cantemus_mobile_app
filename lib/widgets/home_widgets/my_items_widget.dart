import 'package:flutter/material.dart';
import 'package:opalit_mobile/features/my_items_screen/my_items_screen.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/widgets/home_widgets/sub_widgets/header_card.dart';
import 'package:opalit_mobile/widgets/home_widgets/sub_widgets/my_item_card_display.dart';

class MyItemsWidget extends StatefulWidget {
  const MyItemsWidget({super.key});

  @override
  State<MyItemsWidget> createState() => _MyItemsWidgetState();
}

class _MyItemsWidgetState extends State<MyItemsWidget> {
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        HeaderCardWidget(
          title: myItemsText,
          navigateScreen: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MyItemsScreen(),
            ),
          ),
        ),
        const MyItemsCardDisplay(),
      ],
    );
  }
}
