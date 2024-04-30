import 'package:cantemus_mobile/widgets/screen_body_widget/screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/features/authentication_screens/forgot_password_screen.dart';
import 'package:cantemus_mobile/features/authentication_screens/signup_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/signin_radio_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/text_field_auth_widget.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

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

    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(signInScreenPadding),
          child: SingleChildScrollView(
            reverse: true,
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
                      signInText,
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
                  controller: _email,
                  isPassword: false,
                  icons: FontAwesomeIcons.envelopesBulk,
                ),
                const Gap(gapBetweenForms),
                AuthenticationTextFieldWidget(
                  hintText: passwordText,
                  controller: _password,
                  isPassword: true,
                  icons: FontAwesomeIcons.lock,
                ),
                Row(
                  children: [
                    Expanded(
                      flex: flexRadioButton,
                      child: RadioButtonWidget(text: rememberMe),
                    ),
                    Expanded(
                      flex: flexForgotPassword,
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForgotPasswordScreen(),
                          ),
                        ),
                        child: const Text(
                          forgotPasswordText,
                          style: TextStyle(
                            fontSize: forgotPasswordFont,
                            color: brown,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(gapBetweenFormsAndButton),
                AuthenticationButton(
                  buttonText: signInText,
                  callBackFunction: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ScreenBody(),
                    ),
                  ),
                  isColored: true,
                  isTextColored: false,
                ),
                const Gap(gapBetweenButtons),
                AuthenticationButton(
                  buttonText: signUpText,
                  callBackFunction: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpScreen(),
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
      ),
    );
  }
}
