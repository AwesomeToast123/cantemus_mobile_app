import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_folder_window.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_window.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:flutter/material.dart';

class FileExplorerHomeWindow extends StatefulWidget {
  const FileExplorerHomeWindow({
    required this.isSearching,
    this.onSearchFile,
    this.onDeleteInput,
    this.fileResult,
    super.key,
  });

  final bool isSearching;
  final Function(String)? onSearchFile;
  final VoidCallback? onDeleteInput;
  final Async<List<FileExtractModel>>? fileResult;

  @override
  State<FileExplorerHomeWindow> createState() => _FileExplorerHomeWindowState();
}

class _FileExplorerHomeWindowState extends State<FileExplorerHomeWindow> {
  TextEditingController sharedSearch = TextEditingController();

  List<bool> isSelect = [true, false];
  bool isEmpty = false;
  late bool isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: folderTabHeight,
          width: context.screenWidth,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                foldersText,
                style: TextStyle(
                  fontSize: fontSizeFileExplorerWindow,
                ),
              ),
              FileExplorerFolderList(
                fileResult: widget.fileResult,
              ),
            ],
          ),
        ),
        Expanded(
          //height: context.screenHeight,
          child: FileExplorerScreenWindow(
            isSearching: widget.isSearching,
            fileResult: widget.fileResult,
          ),
        ),
      ],
    );
  }
}
