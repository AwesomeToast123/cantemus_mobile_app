import 'dart:core';
import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/widgets/bottom_nav_widgets/item_list_card.dart';
import 'package:flutter/material.dart';

class FolderWidget extends StatefulWidget {
  const FolderWidget({super.key});

  @override
  State<FolderWidget> createState() => _FolderWidgetState();
}

class _FolderWidgetState extends State<FolderWidget> {
  final data = ItemCardData();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      width: 500,
      child: ListItemCard(
        owner: data.dataSampleFolder[0].owner,
        fileExtension: data.dataSampleFolder[0].fileExtension,
        title: data.dataSampleFolder[0].title,
        dateModified: data.dataSampleFolder[0].dateModified,
        isFolder: data.dataSampleFolder[0].isFolder,
      ),
    );
  }
}
