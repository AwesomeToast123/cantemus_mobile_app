import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_outcome_create_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';

class DialogFooter extends StatefulWidget {
  const DialogFooter({
    required this.eventId,
    required this.users,
    super.key,
  });

  final String eventId;
  final String users;

  @override
  State<DialogFooter> createState() => _DialogFooterState();
}

class _DialogFooterState extends State<DialogFooter> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: const TextSpan(
            children: [
              WidgetSpan(child: Icon(FontAwesomeIcons.link, color: brown)),
              WidgetSpan(child: SizedBox(width: widgetSpanWidth)),
              TextSpan(
                text: copyLinkText,
                style: TextStyle(color: brown),
              ),
            ],
          ),
        ),
        UniversalButton(
            text: saveText,
            function: () async {
              final bool isShared = await ApiService().sharedApi.shareItem(
                    items: widget.eventId,
                    users: widget.users,
                  );
              if (isShared == true) {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const DialogOutcomeCreateItemWidget(outcome: true);
                    });
              } else {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const DialogOutcomeCreateItemWidget(outcome: true);
                    });
              }
            }),
      ],
    );
  }
}
