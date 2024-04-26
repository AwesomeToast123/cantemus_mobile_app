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
    var isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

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
                    size: isPortrait ? null : iconSizeLandscape,
                  )
                : Icon(
              widget.icon,
                    color: white,
                    size: isPortrait ? null : iconSizeLandscape,
                  ),
            const Gap(gapButtonSortItemSeparator),
            Text(
              widget.text,
              style: TextStyle(
                fontSize:
                    isPortrait ? itemSortFontSize : itemSortFontSizeLandscape,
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
