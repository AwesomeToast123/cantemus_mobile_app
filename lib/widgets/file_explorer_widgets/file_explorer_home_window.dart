import 'dart:async';

import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_folder_window.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_explorer_window.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_screen_window_folder.dart';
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
  late Timer _debounce;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:Column(
        children: [
          SizedBox(
            height: folderTabHeight,
            child: FileExplorerFolderList(
              fileResult: widget.fileResult,
            ),
          ),
          SizedBox(
            height: context.screenHeight,
            child: FileExplorerScreenWindow(
              isSearching: widget.isSearching,
              fileResult: widget.fileResult,
            ),
          ),
        ],
      ),
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
