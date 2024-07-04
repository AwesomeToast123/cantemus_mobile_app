import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class ScreenBody extends StatefulWidget {
  const ScreenBody({
    super.key,
    this.eventDetail,
  });

  final Async<List<EventModel>>? eventDetail;

  @override
  State<ScreenBody> createState() => _ScreenBodyState();
}

class _ScreenBodyState extends State<ScreenBody> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: widget.eventDetail?.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          (data) {
        return Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              itemCount: data.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (_, index) {
                return Text(data[index].eventTitle);
              },
            ),
          ],
        );
      }, error: (errorMessage) {
        WidgetsBinding.instance.addPostFrameCallback(
            (_) => _showErrorMessageSnackbar(context, errorMessage));
        return const Center(child: Text(blankText));
      }),
    );
  }

  void _showErrorMessageSnackbar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
