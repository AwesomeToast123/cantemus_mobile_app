import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_list_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FileExplorerList extends StatefulWidget {
  const FileExplorerList({
    required this.isSearching,
    this.fileResult,
    super.key,
  });

  final Async<List<FileExtractModel>>? fileResult;
  final bool isSearching;


  @override
  State<FileExplorerList> createState() => _FileExplorerListState();
}

class _FileExplorerListState extends State<FileExplorerList> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: sizedBoxListHeight,
        child: widget.fileResult?.when(
          (data) {
            if(data.isEmpty){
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
              itemCount: data.length ?? 0,
              itemBuilder: (context, index) {
                return SizedBox(
                  height: sizedBoxListCardHeight,
                  child: FileExplorerListCard(
                    eventTitle: data[index].fileTitle,
                    dateModified: data[index].name,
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
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
