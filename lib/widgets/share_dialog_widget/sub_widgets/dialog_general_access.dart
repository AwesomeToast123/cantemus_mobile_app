import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_dropdown.dart';

class DialogGeneralAccess extends StatelessWidget {
  const DialogGeneralAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          generalAccessText,
          style: TextStyle(color: boldGray),
        ),
        Gap(gapGeneralAccess),
        DialogDropdown(),
      ],
    );
  }
}
