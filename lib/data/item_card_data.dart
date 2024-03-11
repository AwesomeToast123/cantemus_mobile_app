import 'package:cantemus_mobile/model/item_card_model.dart';

class ItemCardData {
  final data = const <ItemCardModel>[
    ItemCardModel(
        title: "Choir Rehearsal",
        dateModified: "13-02-2023",
        owner: "Me",
        isFolder: true,
        fileExtension: '.pdf'),
    ItemCardModel(
        title: "Choir Rehearsal2",
        dateModified: "13-04-2023",
        owner: "Me",
        isFolder: false,
        fileExtension: '.txt'),
    ItemCardModel(
        title: "Choir Rehearsal3",
        dateModified: "13-01-2023",
        owner: "Me",
        isFolder: false,
        fileExtension: '.txt'),
    ItemCardModel(
        title: "Choir Rehearsal4",
        dateModified: "13-07-2023",
        owner: "Me",
        isFolder: false,
        fileExtension: '.pdf'),
    ItemCardModel(
        title: "Choir Rehearsal5",
        dateModified: "13-02-2023",
        owner: "Me",
        isFolder: true,
        fileExtension: '.pdf'),
    ItemCardModel(
        title: "Choir Rehearsal6",
        dateModified: "13-04-2023",
        owner: "Me",
        isFolder: true,
        fileExtension: '.txt'),
    ItemCardModel(
        title: "Choir Rehearsal7",
        dateModified: "13-01-2023",
        owner: "Me",
        isFolder: false,
        fileExtension: '.txt'),
    ItemCardModel(
        title: "Choir Rehearsal8",
        dateModified: "13-07-2023",
        owner: "Me",
        isFolder: false,
        fileExtension: '.pdf'),
  ];

  final menuItem = const <String>[
    "Name",
    "Last Modified",
    "Last Opened",
    "Last Modified by me",
    "Last Opened by me",
  ];
}
