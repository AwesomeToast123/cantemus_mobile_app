import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderCreateEvent({
  required BuildContext context,
  required String title,
  required String eventTitle,
  required String comment,
  required List<String> tags,
  required List<String> label,
  required String location,
  required String date,
  required int qty,
  required int color,
}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.all(paddingCreateEvents),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(
                  Radius.circular(radiusCircularCreateEvents))),
          height: heightDialogCreateEvents,
          child: Text(
            title,
            style: const TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  backToEditingText,
                  style: TextStyle(
                    color: boldGray,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  ApiService().eventApi.createEvent(
                        date: "Something",
                        title: eventTitle,
                        comment: comment,
                        image: "Image Sample",
                        location: location,
                        qty: qty,
                        color: color,
                        labels: label,
                        tags: tags,
                      );
                  ApiService().guestApi.addGuest(
                        uuid: "16eec125-c3da-4e53-8b22-eefe8c9018e1",
                      );
                },
                child: const Text(
                  sendText,
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
