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
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Padding(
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
                    Divider(color: grey),
                    Padding(
                      padding: EdgeInsets.all(paddingSortItem),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: nameItemHeader,
                              icon: Icons.arrow_upward,
                            ),
                          ),
                          Gap(gapBottomModalSeparator),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: sortLastModifiedText,
                              icon: Icons.arrow_downward,
                            ),
                          ),
                          Gap(gapBottomModalSeparator),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: sortLastOpenedText,
                              icon: Icons.arrow_downward,
                            ),
                          ),
                          Gap(gapBottomModalSeparator),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: lastModifiedByMeText,
                              icon: Icons.arrow_downward,
                            ),
                          ),
                          Gap(gapBottomModalSeparator),
                          SizedBox(
                            width: sizedBoxWidthSortItem,
                            height: sizedBoxHeightSortItem,
                            child: ButtonSortItem(
                              text: lastOpenedByMeText,
                              icon: Icons.arrow_downward,
                            ),
                          ),
                        ],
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
