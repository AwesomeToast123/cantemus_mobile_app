import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/folder_content_widgets/folder_explorer_list_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FileExplorerFolderList extends StatefulWidget {
  FileExplorerFolderList({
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
    return SingleChildScrollView(
      child: SizedBox(
        height: heightSizeFileExplorerWindow,
        width: context.screenWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              foldersText,
              style: TextStyle(
                fontSize: fontSizeFileExplorerWindow,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  child: widget.fileResult?.when(
                    (data) {
                      if (data.isEmpty) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.all(
                                    Radius.circular(radiusOfCard)),
                              ),
                              child: const Row(
                                children: [
                                  Text(nameItemHeader),
                                ],
                              ),
                            ),
                            const Gap(gapEmptyScreenAbove),
                          ],
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: 1,
                        itemBuilder: (context, index) {
                           SizedBox(
                            height: sizedBoxListCardHeight,
                            child:  Container(
                              decoration:  const BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.all(
                                    Radius.circular(radiusOfCard)),
                              ),
                              child:  Row(
                                children: [
                                  const Positioned(
                                    left: positionLeftShared,
                                    child: CircleAvatar(
                                      backgroundColor: brown,
                                      child: CircleAvatar(
                                        child: Icon(
                                           FontAwesomeIcons.solidFolder,
                                         ),
                                        ),
                                      ),
                                    ),
                                   const Gap(gapFileExplorerFolderWindow),
                                   Text(data[index].fileTitle.toString() ?? "Remember"),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (errorMessage) {
                      WidgetsBinding.instance.addPostFrameCallback((_) =>
                          _showErrorMessageSnackBar(context, errorMessage));
                      return const Center(child: Text(blankText));
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pullRefresh() async {
    List<FileExtractModel> freshList =
        await ApiService().itemCreateApi.getItem(offset: 0, limit: 20);
    setState(() {
      //widget.fileResult = freshList;
    });
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
