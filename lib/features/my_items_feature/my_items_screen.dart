import 'package:cantemus_mobile/features/my_items_feature/my_items_screen_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:flutter/material.dart';

class MyItemsScreen extends StatelessWidget {
  const MyItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      appBar: AppBarWidget(headerText: myItemsText),
      body: SafeArea(
        child: MyItemsContent(),
      ),
    );
  }
}
