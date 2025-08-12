import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DialogPersonCardWidget extends StatelessWidget {
  const DialogPersonCardWidget({
    required this.ownerName,
    required this.emailId,
    required this.itemHeader,
    required this.image,
    super.key,
  });

  final String ownerName;
  final String emailId;
  final String itemHeader;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    child: Text(
                      ownerName,
                      style: const TextStyle(
                        fontSize: fontSizePeopleWithAccess,
                        color: black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    emailId,
                    style: const TextStyle(
                      color: boldGray,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            itemHeader,
            style: const TextStyle(
              color: boldGray,
              fontSize: fontSizePeopleWithAccess,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
