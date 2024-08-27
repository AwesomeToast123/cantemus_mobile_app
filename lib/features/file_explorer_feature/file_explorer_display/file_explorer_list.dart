import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_list_card.dart';
import 'package:flutter/material.dart';

class FileExplorerList extends StatefulWidget {
  const FileExplorerList({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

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
        child: widget.eventResult?.when(
          (data) => Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: sizedBoxListCardHeight,
                        child: FileExplorerListCard(
                          eventTitle: data[index].eventTitle,
                          dateModified: data[index].updatedAt,
                        ),
                      );
                    },
                  ),
                ],
              ),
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
