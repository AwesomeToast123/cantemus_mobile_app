import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ButtonSortItem extends StatefulWidget {
  ButtonSortItem({
    required this.text,
    required this.icon,
    required this.isSelected,
    super.key,
  });

  final String text;
  final IconData icon;
  bool isSelected;

  @override
  State<ButtonSortItem> createState() => _ButtonSortItemState();
}

class _ButtonSortItemState extends State<ButtonSortItem> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Row(
        children: [
          widget.isSelected == false
              ? Container()
              : Icon(
                  widget.icon,
                  color: brown,
                ),
          const Gap(gapBottomModalSeparator),
          Text(
            widget.text,
            style: const TextStyle(
              fontSize: itemSortFontSize,
              fontWeight: FontWeight.w600,
              color: brown,
            ),
          ),
        ],
      ),
      onTap: () {
        setState(() => widget.isSelected = !widget.isSelected);
      },
    );
  }
}
