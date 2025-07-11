import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/features/folder_content_screen/folder_content_screen.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/folder_content_widgets/folder_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerFolderList extends StatefulWidget {
  const FileExplorerFolderList({
    this.fileResult,
    super.key,
  });

  final Async<List<FileExtractModel>>? fileResult;

  @override
  State<FileExplorerFolderList> createState() => _FileExplorerFolderListState();
}

class _FileExplorerFolderListState extends State<FileExplorerFolderList> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          foldersText,
          style: TextStyle(
            fontSize: fontSizeFileExplorerWindow,
          ),
        ),
        SizedBox(
          width: context.screenWidth,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: widget.fileResult?.when(
              (data) {
                if (data.isEmpty) {
                  return const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FileEmptyScreen(),
                      Gap(gapEmptyScreenAbove),
                    ],
                  );
                }
                return Row(
                  children: [
                    SizedBox(
                      height: fileExplorerFolderWindowHeight,
                      width: context.screenWidth,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: ()  => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FolderContentScreen(title: data[index].fileTitle!)
                              ),
                            ),
                            child: Row(
                              children: [
                                const Gap(gapFolderCardWindow),
                                Container(
                                  padding: const EdgeInsets.only(
                                      left: itemFolderCardPadding),
                                  width: itemFolderCardWidth,
                                  height: itemFolderCardHeight,
                                  decoration: const BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(radiusOfCard)),
                                  ),
                                  child: FolderCardWidget(
                                      folderTitle:
                                          data[index].fileTitle ?? "Tags"),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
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
        ),
      ],
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
