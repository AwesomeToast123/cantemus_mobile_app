import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class MyItemsContent extends StatefulWidget {
  const MyItemsContent({super.key});

  @override
  State<MyItemsContent> createState() => _MyItemsContentState();
}

class _MyItemsContentState extends State<MyItemsContent> {
  TextEditingController myItemsSearch = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Container(
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SearchBarWidget(searchText: myItemsSearch),
            const Gap(gapItemCardSeperator),
            const FileEmptyScreen(),
          ],
        ),
      ),
    );
  }
}
