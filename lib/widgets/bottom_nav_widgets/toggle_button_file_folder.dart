import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class ToggleButtonFileFolder extends StatefulWidget {
  ToggleButtonFileFolder({
    required this.isSelect,
    super.key,
  });

  List<bool> isSelect;

  @override
  State<ToggleButtonFileFolder> createState() => _ToggleButtonFileFolderState();
}

class _ToggleButtonFileFolderState extends State<ToggleButtonFileFolder> {
  @override
  Widget build(BuildContext context) {
    return ToggleButtons(
      isSelected: widget.isSelect,
      selectedColor: Colors.white,
      color: brown,
      fillColor: brown,
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
      renderBorder: true,
      borderColor: brown,
      borderRadius: BorderRadius.circular(radiusToggleButton),
      children: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: paddingHorizontalToggle),
          child: Text(
            fileText,
            style: TextStyle(fontSize: fontSizeToggle),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: paddingHorizontalToggle),
          child: Text(
            folderText,
            style: TextStyle(fontSize: fontSizeToggle),
          ),
        ),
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
    );
  }
}
