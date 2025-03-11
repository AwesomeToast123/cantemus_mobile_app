import 'package:cantemus_mobile/api/models/shared/shared_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_screen_display/shared_empty.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/shared_window_mode.dart';
import 'package:flutter/material.dart';

class SharedScreenWindowed extends StatefulWidget {
  const SharedScreenWindowed({
    required this.isSearching,
    required this.onRefreshShared,
    this.eventResult,
    super.key,
  });

  final Async<List<SharedExtractModel>>? eventResult;
  final Function()? onRefreshShared;
  final bool isSearching;

  @override
  State<SharedScreenWindowed> createState() => _SharedScreenWindowedState();
}

class _SharedScreenWindowedState extends State<SharedScreenWindowed> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        height: context.screenHeight,
        child: widget.eventResult?.when(
          (data) {
            if (data.isEmpty) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: SharedEmptyScreen(),
                  ),
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                widget.onRefreshShared!();
              },
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: windowCrossAxisSpacing,
                  mainAxisSpacing: windowMainAxisSpacing,
                  crossAxisCount: windowCrossAxisCount,
                ),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: sizedBoxWidthWindow,
                    width: sizedBoxHeightWindow,
                    child: SharedWindowMode(
                      title: data[index].eventTitle,
                      modified: data[index].createAt,
                      eventUuid: data[index].uuid,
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
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
