class ItemCardModel {
  const ItemCardModel({
    required this.title,
    required this.dateModified,
    required this.owner,
    required this.isFolder,
    required this.fileExtension,
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final bool isFolder;
}
