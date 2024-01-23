import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';

class MyItemsCardDisplay extends StatefulWidget {
  const MyItemsCardDisplay({super.key});

  @override
  State<MyItemsCardDisplay> createState() => _MyItemsCardDisplayState();
}

class _MyItemsCardDisplayState extends State<MyItemsCardDisplay> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCardCountPlaceHolder,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: containerHeight,
            decoration: const BoxDecoration(color: white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: brown,
                    ),
                    Gap(gapFavoriteCardSeparator),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: sizedBoxWidth,
                          child: Text(
                            upcomingEventNamePlaceHolder,
                            style: TextStyle(
                              fontSize: eventNameFont,
                              color: brown,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(placeHolderDate),
                      ],
                    ),
                  ],
                ),
                const Gap(gapFavoriteCardSeparator),
                Row(
                  children: [
                    const SizedBox(
                      child: Text(
                        ownerPlaceHolder,
                        style: TextStyle(
                          color: charcoal,
                          fontSize: eventDescriptionFont,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        FontAwesomeIcons.ellipsisVertical,
                        color: brown,
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
