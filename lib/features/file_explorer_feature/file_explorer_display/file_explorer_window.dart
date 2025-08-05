import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_item_screen_window_mode.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerScreenWindow extends StatefulWidget {
  const FileExplorerScreenWindow({
    required this.isSearching,
    required this.isConnected,
    this.fileResult,
    super.key,
  });

  final Async<List<FileExtractModel>>? fileResult;
  final bool isSearching;
  final bool isConnected;


  @override
  State<FileExplorerScreenWindow> createState() =>
      _FileExplorerScreenWindowState();
}

class _FileExplorerScreenWindowState extends State<FileExplorerScreenWindow> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Expanded(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            filesText,
            style: TextStyle(
              fontSize: fontSizeFileExplorerWindow,
            ),
          ),
          const Gap(10),
          SizedBox(
            height: context.screenHeight,
            child: widget.fileResult?.when(
              (data) {
                if (data.isEmpty) {
                  return const Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FileEmptyScreen(),
                    ],
                  );
                }
                return GridView.builder(
                  itemCount: data.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: windowCrossAxisSpacing,
                    mainAxisSpacing: windowMainAxisSpacing,
                    crossAxisCount: windowCrossAxisCount,
                  ),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: context.screenHeight,
                      width: sizedBoxHeightWindow,
                      child: ItemScreenWindow(
                        isFolder: true,
                        title: data[index].fileTitle ?? fileTitleText,
                        fileExtension: pdfText,
                        modified: data[index].name ?? modifiedText,
                        owner: data[index].name ?? ownerPlaceHolder,
                        eventUuid: data[index].uuid,
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (errorMessage) {
                WidgetsBinding.instance.addPostFrameCallback(
                    (_) => _showErrorMessageSnackBar(context, errorMessage));
                return const Center(child: Text(blankText));
              },
            ),
          ),
        ],
      )),
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
