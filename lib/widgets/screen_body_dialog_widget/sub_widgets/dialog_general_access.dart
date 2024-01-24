import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_dropdown.dart';

class DialogGeneralAccess extends StatelessWidget {
  const DialogGeneralAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          generalAccessText,
          style: TextStyle(color: grey),
        ),
        Gap(gapGeneralAccess),
        DialogDropdown(),
      ],
    );
  }
}
