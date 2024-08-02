import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/signin_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:flutter/material.dart';

class AuthenticationSuccessScreen extends StatefulWidget {
  const AuthenticationSuccessScreen({
    required this.email,
    required this.password,
    super.key,
  });

  final String email;
  final String password;

  @override
  State<AuthenticationSuccessScreen> createState() =>
      _AuthenticationSuccessScreenState();
}

class _AuthenticationSuccessScreenState
    extends State<AuthenticationSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text(successText),
          AuthenticationButton(
            buttonText: alreadyHaveAnAccount,
            callBackFunction: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SignInScreen(),
              ),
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
