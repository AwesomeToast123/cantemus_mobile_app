import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

Future<void> dialogBuilderUpdatedEvent({
  required BuildContext context,
  required String eventId,
  required String title,
  required String comment,
  required String location,
  required int qty,
  required int color,
  required String image,
  required String date,
  required List<String> labels,
  required List<String> tags,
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
          child: const Text(
            confirmationUpdate,
            style: TextStyle(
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
                onTap: () {
                  ApiService().eventApi.updateEvent(
                    eventId: eventId,
                    date: "Something",
                    title: title,
                    comment: comment,
                    image: "Image Sample",
                    location: location,
                    qty: qty,
                    color: color,
                    labels: [],
                    tags: [],
                  );
                  Navigator.pop(context);
                },
                child: const Text(
                  "Yes",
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
