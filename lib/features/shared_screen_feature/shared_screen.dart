import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/shared_screen_feature/shared_screen_display/shared_screen_portrait.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:flutter/material.dart';

class SharedScreen extends StatefulWidget {
  const SharedScreen({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  State<SharedScreen> createState() => _SharedScreenState();
}

class _SharedScreenState extends State<SharedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.eventResult?.when(
          (data) {
            return ListView.builder(
              itemCount: 1,
              itemBuilder: (context, index) {
                return const SizedBox(
                  height: 1000,
                  child: SharedScreenPortrait(),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (errorMessage) {
            WidgetsBinding.instance.addPostFrameCallback(
                (_) => _showErrorMessageSnackbar(context, errorMessage));
            return const Center(child: Text(""));
          }),
    );
  }

  void _showErrorMessageSnackbar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? "")),
    );
  }
}
