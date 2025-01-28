import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/button_sort_widget/button_sort_item.dart';
import 'package:flutter/material.dart';

class ButtonSortCollection extends StatefulWidget {
  const ButtonSortCollection({super.key});

  @override
  State<ButtonSortCollection> createState() => _ButtonSortCollectionState();
}

class _ButtonSortCollectionState extends State<ButtonSortCollection> {
  final List<bool> _isSelected = [false, false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height: buttonSortCollectionHeight,
            width: buttonSortCollectionWidth,
            child: ToggleButtons(
              direction: Axis.vertical,
              isSelected: _isSelected,
              children: [
                SizedBox(
                  width: sizedBoxWidthSortItem,
                  height: sizedBoxHeightSortItem,
                  child: ButtonSortItem(
                    text: nameItemHeader,
                    icon: Icons.arrow_upward,
                    isSelected: _isSelected.first,
                  ),
                ),
                SizedBox(
                  width: sizedBoxWidthSortItem,
                  height: sizedBoxHeightSortItem,
                  child: ButtonSortItem(
                    text: sortLastModifiedText,
                    icon: Icons.arrow_downward,
                    isSelected: _isSelected.first,
                  ),
                ),
                SizedBox(
                  width: sizedBoxWidthSortItem,
                  height: sizedBoxHeightSortItem,
                  child: ButtonSortItem(
                    text: sortLastOpenedText,
                    icon: Icons.arrow_downward,
                    isSelected: _isSelected.first,
                  ),
                ),
                SizedBox(
                  width: sizedBoxWidthSortItem,
                  height: sizedBoxHeightSortItem,
                  child: ButtonSortItem(
                    text: lastModifiedByMeText,
                    icon: Icons.arrow_downward,
                    isSelected: _isSelected.first,
                  ),
                ),
                SizedBox(
                  width: sizedBoxWidthSortItem,
                  height: sizedBoxHeightSortItem,
                  child: ButtonSortItem(
                    text: sortLastOpenedText,
                    icon: Icons.arrow_downward,
                    isSelected: _isSelected.first,
                  ),
                ),
              ],
              onPressed: (int newIndex) {
                setState(() {
                  for (int index = 0; index < _isSelected.length; index++) {
                    if (index == newIndex) {
                      _isSelected[index] = !_isSelected[index];
                    }
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
