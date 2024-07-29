import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_detail_widget/event_comment_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ToggleButtonViewer extends StatefulWidget {
  ToggleButtonViewer({
    required this.isSelect,
    super.key,
  });

  List<bool> isSelect;

  @override
  State<ToggleButtonViewer> createState() => _ToggleButtonViewerState();
}

class _ToggleButtonViewerState extends State<ToggleButtonViewer> {
  final screens = [
    const EventCommentCard(comment: "com", headerTitle: "ment"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ToggleButtons(
          isSelected: widget.isSelect,
          selectedColor: Colors.white,
          color: brown,
          fillColor: brown,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          renderBorder: true,
          borderColor: brown,
          borderRadius: BorderRadius.circular(radiusToggleButton),
          children: const [
            Icon(FontAwesomeIcons.alignJustify),
            Icon(FontAwesomeIcons.tableCells),
          ],
          onPressed: (int newIndex) {
            setState(
              () {
                for (int index = 0; index < widget.isSelect.length; index++) {
                  if (index == newIndex) {
                    widget.isSelect[index] = true;
                  } else {
                    widget.isSelect[index] = false;
                  }
                }
              },
            );
          },
        ),
      ],
    );
  }
}
