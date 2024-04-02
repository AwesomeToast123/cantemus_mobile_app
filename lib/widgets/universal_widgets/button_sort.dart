import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/button_sort_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ButtonSortWidget extends StatefulWidget {
  const ButtonSortWidget({super.key});

  @override
  State<ButtonSortWidget> createState() => _ButtonSortWidgetState();
}

class _ButtonSortWidgetState extends State<ButtonSortWidget> {
  List<bool> _isSelected = [true, false, false, false, false];

  //final String

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(backgroundColor: MaterialStateProperty.all(brown)),
      onPressed: () {
        showModalBottomSheet<void>(
          context: context,
          builder: (BuildContext context) {
            return SingleChildScrollView(
              child: Container(
                height: heightBottomModal,
                decoration: const BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(radiusFilterButton),
                    topRight: Radius.circular(radiusFilterButton),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.only(
                        left: paddingSortLeft,
                        top: paddingSortTop,
                      ),
                      child: Text(
                        sortByText,
                        style: TextStyle(
                          fontSize: headerSortFontSize,
                          fontWeight: FontWeight.w600,
                          color: brown,
                        ),
                      ),
                    ),
                    const Divider(color: grey),
                    Padding(
                      padding: const EdgeInsets.all(paddingSortItem),
                      child: ToggleButtons(
                        isSelected: _isSelected,
                        children: [
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: nameItemHeader,
                              icon: Icons.arrow_upward,
                              isSelected: _isSelected[0],
                            ),
                          ),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: sortLastModifiedText,
                              icon: Icons.arrow_downward,
                              isSelected: _isSelected[1],
                            ),
                          ),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: sortLastOpenedText,
                              icon: Icons.arrow_downward,
                              isSelected: _isSelected[2],
                            ),
                          ),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: lastModifiedByMeText,
                              icon: Icons.arrow_downward,
                              isSelected: _isSelected[3],
                            ),
                          ),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: sortLastOpenedText,
                              icon: Icons.arrow_downward,
                              isSelected: _isSelected[4],
                            ),
                          ),
                        ],
                        onPressed: (int newIndex) {
                          setState(() {
                            for (int index = 0;
                                index < _isSelected.length;
                                index++) {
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
              ),
            );
          },
        );
      },
      child: const Center(
        child: Text(
          sortByText,
          style: TextStyle(
            color: white,
            fontSize: fontSizeSortButtonText,
          ),
        ),
      ),
    );
  }
}
