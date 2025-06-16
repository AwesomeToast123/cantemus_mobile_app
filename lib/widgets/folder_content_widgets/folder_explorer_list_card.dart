import 'package:flutter/material.dart';

class FolderExplorerListCard extends StatelessWidget {
  const FolderExplorerListCard({
    super.key,
    required this.eventUuid,
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "00000000-0000-0000-0000-000000000000",
    this.isFolder = false,
    this.fileExtension = ".pdf",
    this.name = "Name",
  });

  final String title;
  final String dateModified;
  final String owner;
  final String fileExtension;
  final String name;
  final bool isFolder;
  final String eventUuid;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
