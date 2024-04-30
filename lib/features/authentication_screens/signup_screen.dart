import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/features/authentication_screens/signin_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/text_field_auth_widget.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _registerEmail = TextEditingController();
  final TextEditingController _registerPassword = TextEditingController();

  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    _registerEmail.dispose();
    _registerPassword.dispose();
    super.dispose();
  }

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
              const Gap(gapTopOfTitle),
              const Center(
                child: Text(
                  titleText,
                  style: TextStyle(
                    fontFamily: 'Nautigal Bold',
                    fontSize: titleFont,
                  ),
                ),
              ),
              const Gap(gapBetweenHeader),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    signUpTextHeader,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: signInTextFont,
                      color: charcoal,
                    ),
                  ),
                  Text(
                    createAnAccount,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: createAnAccountFont,
                      color: charcoal,
                    ),
                  ),
                ],
              ),
              const Gap(gapBetweenHeaderAndForms),
              AuthenticationTextFieldWidget(
                hintText: emailText,
                controller: _registerEmail,
                isPassword: false,
                icons: FontAwesomeIcons.envelopesBulk,
              ),
              const Gap(gapBetweenForms),
              AuthenticationTextFieldWidget(
                hintText: passwordText,
                controller: _registerPassword,
                isPassword: true,
                icons: FontAwesomeIcons.lock,
              ),
              const Gap(gapBetweenFormsAndButton),
              AuthenticationButton(
                buttonText: signUpTextHeader,
                callBackFunction: () => {},
                isColored: true,
                isTextColored: false,
              ),
              const Gap(gapBetweenButtons),
              AuthenticationButton(
                buttonText: alreadyHaveAnAccount,
                callBackFunction: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SignInScreen(),
                  ),
                ),
                isColored: false,
                isTextColored: true,
                fontSize: signUpTextFont,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
