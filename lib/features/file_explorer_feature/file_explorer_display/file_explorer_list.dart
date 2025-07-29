import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/features/file_explorer_feature/file_explorer_display/file_empty.dart';
import 'package:cantemus_mobile/api/models/file/file_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/file_explorer_widgets/file_explorer_list_card.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/bottom_modal_sheet.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FileExplorerList extends StatefulWidget {
  FileExplorerList({
    required this.isSearching,
    required this.isConnected,
    this.fileResult,
    super.key,
  });

  Async<List<FileExtractModel>>? fileResult;
  final bool isSearching;
  final bool isConnected;

  @override
  State<FileExplorerList> createState() => _FileExplorerListState();
}

class _FileExplorerListState extends State<FileExplorerList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _displayBottomSheet(context),
        child: const Icon(
          FontAwesomeIcons.squarePlus,
          color: gold,
        ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: context.screenHeight,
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
              return RefreshIndicator(
                onRefresh: _pullRefresh,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: sizedBoxListCardHeight,
                      width: sizedBoxHeightWindow,
                      child: FileExplorerListCard(
                        dateModified: data[index].name ?? "Modified",
                        fileExtension: ".pdf",
                        isFolder: true,
                        owner: data[index].owner ?? "Owner",
                        title: data[index].fileTitle ?? "Title",
                        eventUuid: data[index].uuid,
                        name: data[index].name ?? "Name",
                        isConnected: widget.isConnected,
                      ),
                    );
                  },
                ),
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

  Future _displayBottomSheet(BuildContext context) {
    return showModalBottomSheet(
        backgroundColor: white,
        context: context,
        builder: (context) {
          return Expanded(child: BottomModalSheet(context: context));
        });
  }
}
