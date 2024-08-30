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
          function: () {},
        ),
      ],
    );
  }
}
