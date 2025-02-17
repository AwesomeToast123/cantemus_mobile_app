import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/signin_radio_button.dart';
import 'package:flutter/material.dart';

class ChatroomSelectChoirWidget extends StatefulWidget {
  const ChatroomSelectChoirWidget({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  State<ChatroomSelectChoirWidget> createState() =>
      _ChatroomSelectChoirWidgetState();
}

class _ChatroomSelectChoirWidgetState extends State<ChatroomSelectChoirWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.eventResult?.when(
            (data) {
          return Container(
            height: chatRoomSelectHeight,
            width: chatRoomSelectWidth,
            decoration: const BoxDecoration(
              color: white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Center(
                  child: Text(
                    selectChoirText,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: itemCountPlaceHolderValue,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: RadioButtonWidget(text: rememberMe),
                            ),
                          ],
                        );
                      }),
                ),
              ],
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
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
