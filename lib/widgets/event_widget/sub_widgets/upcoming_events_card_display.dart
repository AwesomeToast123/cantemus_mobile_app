import 'package:flutter/material.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';

class UpcomingEventsCardDisplay extends StatefulWidget {
  const UpcomingEventsCardDisplay({super.key});

  @override
  State<UpcomingEventsCardDisplay> createState() =>
      _UpcomingEventsCardDisplayState();
}

class _UpcomingEventsCardDisplayState extends State<UpcomingEventsCardDisplay> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCountPlaceHolder,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: containerHeight,
            decoration: const BoxDecoration(color: white),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FittedBox(
                  alignment: Alignment.centerRight,
                  child: Column(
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
                ),
                FittedBox(
                  alignment: Alignment.centerRight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: sizedBoxWidth,
                        child: Text(
                          placeHolderDescription,
                          style: TextStyle(
                            color: grey,
                            fontSize: eventDescriptionFont,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
