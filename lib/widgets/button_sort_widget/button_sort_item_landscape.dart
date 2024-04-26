import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ButtonSortItemLandscape extends StatefulWidget {
  ButtonSortItemLandscape({
    required this.text,
    required this.icon,
    required this.isSelected,
    super.key,
  });

  final String text;
  final IconData icon;
  bool isSelected;

  @override
  State<ButtonSortItemLandscape> createState() =>
      _ButtonSortItemLandscapeState();
}

class _ButtonSortItemLandscapeState extends State<ButtonSortItemLandscape> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: buttonSortItemHeight,
      decoration: BoxDecoration(
        color: widget.isSelected == false ? white : brown,
        borderRadius: const BorderRadius.all(Radius.circular(buttonSortRadius)),
      ),
      child: GestureDetector(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            widget.isSelected == false
                ? Icon(
                    widget.icon,
                    color: brown,
                  )
                : Icon(
                    widget.icon,
                    color: white,
                  ),
            const Gap(gapButtonSortItemSeparator),
            Text(
              widget.text,
              style: TextStyle(
                fontSize: itemSortFontSize,
                fontWeight: FontWeight.w600,
                color: widget.isSelected ? white : brown,
              ),
            ),
          ],
        ),
        onTap: () {
          setState(() => widget.isSelected = !widget.isSelected);
        },
      ),
    );
  }
}
