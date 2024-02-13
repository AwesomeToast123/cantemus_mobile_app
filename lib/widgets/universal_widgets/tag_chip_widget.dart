import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ChipWidget extends StatelessWidget {
  const ChipWidget({
    required this.label,
    required this.onDeleted,
    required this.index,
    super.key,
  });

  final String label;
  final ValueChanged<int> onDeleted;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: gold,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: gold),
        borderRadius: BorderRadius.all(Radius.circular(radiusSizeChip)),
      ),
      padding: const EdgeInsets.only(),
      label: Text(
        label,
        style: const TextStyle(fontSize: fontSizeChip),
      ),
      deleteIcon: const Icon(
        FontAwesomeIcons.solidCircleXmark,
        size: iconSizeChip,
        color: brown,
      ),
      onDeleted: () => onDeleted(index),
    );
  }
}
