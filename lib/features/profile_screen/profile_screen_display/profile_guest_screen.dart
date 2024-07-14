import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/sign_up_connector.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:flutter/material.dart';

class ProfileGuestScreen extends StatelessWidget {
  const ProfileGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text(youAreAGuest),
          const Text(signUpAsk),
          AuthenticationButton(
            buttonText: signUpText,
            callBackFunction: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SignUpConnector()),
            ),
            isColored: false,
            isTextColored: true,
            fontSize: signUpTextFont,
          ),
        ],
      ),
    );
  }
}
