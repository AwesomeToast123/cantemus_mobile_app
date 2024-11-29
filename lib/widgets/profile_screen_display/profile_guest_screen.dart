import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/sign_up_connector.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ProfileGuestScreen extends StatelessWidget {
  const ProfileGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            FontAwesomeIcons.solidCircleUser,
            color: brown,
            size: authSuccessIconFontSize,
          ),
          const Gap(gapProfileGuestHeader),
          const Text(
            youAreAGuest,
            style: TextStyle(
              fontSize: fontSizeAuthSuccess,
              fontWeight: FontWeight.bold,
              color: brown,
            ),
          ),
          const Text(
            signUpAsk,
            style: TextStyle(
              fontSize: fontSizeGuestSection,
              fontWeight: FontWeight.bold,
              color: brown,
            ),
          ),
          const Gap(gapProfileGuestButton),
          Padding(
            padding: const EdgeInsets.all(profileGuestPaddingButton),
            child: AuthenticationButton(
              buttonText: signUpTextGuest,
              callBackFunction: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SignUpConnector()),
              ),
              isColored: false,
              isTextColored: true,
              fontSize: signUpButtonGuest,
            ),
          ),
        ],
      ),
    );
  }
}
