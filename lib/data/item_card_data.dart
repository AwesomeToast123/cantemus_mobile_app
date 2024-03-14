import 'package:cantemus_mobile/model/item_card_model.dart';

class ItemCardData {
  final data = const <ItemCardModel>[
    ItemCardModel(
      title: "Choir Rehearsal",
      dateModified: "13-02-2023",
      owner: "Ramona Flowers",
      isFolder: true,
      fileExtension: '.pdf',
    ),
    ItemCardModel(
      title: "Choir Rehearsal2",
      dateModified: "13-04-2023",
      owner: "Me",
      isFolder: false,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal3",
      dateModified: "13-01-2023",
      owner: "Jackson B. Graves",
      isFolder: false,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal4",
      dateModified: "13-07-2023",
      owner: "Stacy Morrigan",
      isFolder: false,
      fileExtension: '.pdf',
    ),
    ItemCardModel(
        title: "Choir Rehearsal5",
        dateModified: "13-02-2023",
        owner: "Scott Pilgrim",
        isFolder: true,
        fileExtension: '.pdf'),
    ItemCardModel(
      title: "Choir Rehearsal6",
      dateModified: "13-04-2023",
      owner: "Humphrey Dingleberg",
      isFolder: true,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal7",
      dateModified: "13-01-2023",
      owner: "Elwyn O Neil",
      isFolder: false,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal8",
      dateModified: "13-07-2023",
      owner: "Michael Sandevo",
      isFolder: false,
      fileExtension: '.pdf',
    ),
  ];

  final dataSampleFolder = const <ItemCardModel>[
    ItemCardModel(
      title: "Choir Rehearsal6",
      dateModified: "13-04-2023",
      owner: "Humphrey Dingleberg",
      isFolder: true,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal7",
      dateModified: "13-01-2023",
      owner: "Elwyn O Neil",
      isFolder: false,
      fileExtension: '.txt',
    ),
    ItemCardModel(
      title: "Choir Rehearsal8",
      dateModified: "13-07-2023",
      owner: "Michael Sandevo",
      isFolder: false,
      fileExtension: '.pdf',
    ),
  ];

  final menuItem = const <String>[
    "Name",
    "Last Modified",
    "Last Opened",
    "Last Modified by me",
    "Last Opened by me",
  ];
}
