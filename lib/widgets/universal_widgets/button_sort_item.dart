import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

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
    return Container(
      decoration: BoxDecoration(
          color: widget.isSelected == false ? white : brown,
          borderRadius: const BorderRadius.all(Radius.circular(20))),
      child: GestureDetector(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            widget.isSelected == false
                ? Container()
                : Icon(
                    widget.icon,
                    color: white,
                  ),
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
