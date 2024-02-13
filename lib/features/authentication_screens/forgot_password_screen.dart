import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/features/authentication_screens/otp_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/text_field_auth_widget.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _forgotPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: gold,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(signInScreenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  titleText,
                  style: TextStyle(
                    fontFamily: 'Nautigal Bold',
                    fontSize: titleFont,
                  ),
                ),
              ),
              const Gap(gapForgotPasswordHeader),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    forgotPasswordHeader,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: signInTextFont,
                      color: charcoal,
                    ),
                  ),
                  Text(
                    noWorriesText,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: createAnAccountFont,
                      color: charcoal,
                    ),
                  ),
                ],
              ),
              const Gap(gapForgotPasswordHeader),
              AuthenticationTextFieldWidget(
                hintText: emailText,
                controller: _forgotPassword,
                isPassword: false,
                icons: FontAwesomeIcons.envelopesBulk,
              ),
              const Gap(gapForgotPasswordFormAndButton),
              AuthenticationButton(
                buttonText: nextText,
                callBackFunction: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OtpScreen(),
                  ),
                ),
                isColored: true,
                isTextColored: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
