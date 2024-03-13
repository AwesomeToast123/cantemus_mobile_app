import 'dart:core';
import 'package:cantemus_mobile/data/item_card_data.dart';
import 'package:cantemus_mobile/misc/themes.dart';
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
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: data.dataSampleFolder.length,
              itemBuilder: (BuildContext context, int index) {
                return ListItemCard(
                  owner: data.dataSampleFolder[index].owner,
                  fileExtension: data.dataSampleFolder[index].fileExtension,
                  title: data.dataSampleFolder[index].title,
                  dateModified: data.dataSampleFolder[index].dateModified,
                  isFolder: data.dataSampleFolder[index].isFolder,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
