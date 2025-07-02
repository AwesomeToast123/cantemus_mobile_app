import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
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
    return SizedBox(
      width: context.screenWidth,
      child: widget.fileResult?.when(
        (data) {
          if (data.isEmpty) {
            return const Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FileEmptyScreen(),
                Gap(gapEmptyScreenAbove),
              ],
            );
          }
          return ListView.builder(
            shrinkWrap: true,
            itemCount: 1,
            itemBuilder: (context, index) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.only(left: itemFolderCardPadding),
                    width: itemFolderCardWidth,
                    height: itemFolderCardHeight,
                    decoration: const BoxDecoration(
                      color: white,
                      borderRadius:
                          BorderRadius.all(Radius.circular(radiusOfCard)),
                    ),
                    child: const Row(
                      children: [
                        Icon(FontAwesomeIcons.solidFolder, color: brown),
                        Gap(gapFolderCardWindow),
                        Text(
                          tagsItemHeader,
                          style: TextStyle(color: brown),
                        ),
                      ],
                    ),
                  ),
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
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
