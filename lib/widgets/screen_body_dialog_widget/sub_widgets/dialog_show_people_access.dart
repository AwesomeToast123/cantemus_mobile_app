import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';


class DialogShowPeopleAccess extends StatefulWidget {
  const DialogShowPeopleAccess({super.key});

  @override
  State<DialogShowPeopleAccess> createState() => _DialogShowPeopleAccessState();
}

class _DialogShowPeopleAccessState extends State<DialogShowPeopleAccess> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCountAccessPlaceHolder,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            children: [
              Container(
                height: containerHeight,
                decoration: const BoxDecoration(color: white),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: brown),
                        Gap(gapFavoriteCardSeparator),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: Text(
                                ownerPlaceHolder,
                                style: TextStyle(
                                  fontSize: fontSizePeopleWithAccess,
                                  color: black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              emailIdPlaceHolder,
                              style: TextStyle(
                                color: grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      ownerItemHeader,
                      style: TextStyle(
                        color: grey,
                        fontSize: fontSizePeopleWithAccess,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
