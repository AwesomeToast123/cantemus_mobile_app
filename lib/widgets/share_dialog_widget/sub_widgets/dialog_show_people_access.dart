import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class DialogShowPeopleAccess extends StatefulWidget {
  const DialogShowPeopleAccess({
    this.personName,
    this.emailId,
    this.statusOwner,
    this.image,
    super.key,
  });
  
  final String? personName;
  final String? emailId;
  final String? statusOwner;
  final String? image;

  @override
  State<DialogShowPeopleAccess> createState() => _DialogShowPeopleAccessState();
}

class _DialogShowPeopleAccessState extends State<DialogShowPeopleAccess> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        height: sizeBoxHeight,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: itemCountAccessPlaceHolder,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              children: [
                Container(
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
                                  color: boldGray,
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
                          color: boldGray,
                          fontSize: fontSizePeopleWithAccess,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(gapPeopleWithAccess),
              ],
            );
          },
        ),
      ),
    );
  }
}
