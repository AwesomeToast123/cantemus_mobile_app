import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/signin_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class AuthenticationSuccessScreen extends StatefulWidget {
  const AuthenticationSuccessScreen({
    required this.email,
    required this.password,
    this.isSuccess = true,
    super.key,
  });

  final String email;
  final String password;
  final bool isSuccess;

  @override
  State<AuthenticationSuccessScreen> createState() =>
      _AuthenticationSuccessScreenState();
}

class _AuthenticationSuccessScreenState
    extends State<AuthenticationSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: gold,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            widget.isSuccess
                ? FontAwesomeIcons.solidCircleCheck
                : FontAwesomeIcons.solidCircleXmark,
            color: brown,
            size: authSuccessIconFontSize,
          ),
          const Gap(gapAuthSuccessHeader),
          Text(
            widget.isSuccess ? successText : errorText,
            style: const TextStyle(
              fontSize: fontSizeAuthSuccess,
              fontWeight: FontWeight.bold,
              color: brown,
            ),
          ),
          widget.isSuccess
              ? Container()
              : const Text(
                  codeMismatchText,
                  style: TextStyle(
                    fontSize: fontSizeReasonFailure,
                    fontWeight: FontWeight.w500,
                    color: brown,
                  ),
                ),
          const Gap(gapAuthSuccessButton),
          Padding(
            padding: const EdgeInsets.all(authSuccessButtonPadding),
            child: AuthenticationButton(
              buttonText:
                  widget.isSuccess ? backToSignInText : backToConfirmationText,
              callBackFunction: () async {
                if (widget.isSuccess == true) {
                  await ApiService().authenticationApi.signUp(
                        email: widget.email,
                        password: widget.password,
                      );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignInScreen(),
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              },
              isColored: false,
              isTextColored: true,
              fontSize: fontSizeAuthSuccessButton,
            ),
          ),
        ],
      ),
    );
  }
}
