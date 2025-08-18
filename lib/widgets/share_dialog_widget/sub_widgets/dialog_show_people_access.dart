import 'package:cantemus_mobile/widgets/universal_widgets/dialog_person_card_widget.dart';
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
    this.isEmpty = false,
    super.key,
  });

  final String? personName;
  final String? emailId;
  final String? statusOwner;
  final String? image;
  final bool isEmpty;

  @override
  State<DialogShowPeopleAccess> createState() => _DialogShowPeopleAccessState();
}

class _DialogShowPeopleAccessState extends State<DialogShowPeopleAccess> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          height: dialogShowPeopleAccessHeight,
          width: dialogShowPeopleAccessWidth,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: itemCountAccessPlaceHolder - 1,
            itemBuilder: (BuildContext context, int index) {
              return SizedBox(
                child: widget.isEmpty
                    ? const Column(
                        children: [
                          DialogPersonCardWidget(
                            ownerName: ownerPlaceHolder,
                            emailId: emailIdPlaceHolder,
                            itemHeader: ownerItemHeader,
                            image: blankText,
                          ),
                          Gap(gapPeopleWithAccess),
                        ],
                      )
                    : const Text(
                        dialogShowPeopleAccessEmpty,
                        style: TextStyle(
                          color: grey,
                          fontSize: fontSizeDialogShowEmpty,
                        ),
                      ),
              );
            },
          ),
        ),
      ),
    );
  }
}
