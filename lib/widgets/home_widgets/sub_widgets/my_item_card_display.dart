import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/widgets/shared_tab_widgets/dialog_share_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class MyItemsCardDisplay extends StatefulWidget {
  const MyItemsCardDisplay({
    this.eventTitle,
    this.eventUuid,
    this.eventDateBegin,
    super.key,
  });

  final String? eventTitle;
  final String? eventDateBegin;
  final String? eventUuid;

  @override
  State<MyItemsCardDisplay> createState() => _MyItemsCardDisplayState();
}

class _MyItemsCardDisplayState extends State<MyItemsCardDisplay> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCardCountPlaceHolder,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: containerHeight,
            decoration: const BoxDecoration(color: white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    const CircleAvatar(backgroundColor: brown),
                    const Gap(gapFavoriteCardSeparator),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: sizedBoxWidth,
                          child: Text(
                            widget.eventTitle ?? upcomingEventNamePlaceHolder,
                            style: const TextStyle(
                              fontSize: eventNameFont,
                              color: brown,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          context.cutDate(widget.eventDateBegin.toString()),
                        ),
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
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => DialogShareWidget(
                            title: widget.eventTitle.toString(),
                            eventUuid: widget.eventUuid.toString(),
                          ),
                        );
                      },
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
