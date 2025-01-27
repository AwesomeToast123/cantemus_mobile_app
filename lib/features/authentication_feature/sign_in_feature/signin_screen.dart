import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/api/models/events/event_model.dart';
import 'package:cantemus_mobile/widgets/forgot_password_widgets/forgot_password_screen.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_up_feature/sign_up_connector.dart';
import 'package:cantemus_mobile/features/screen_body_feature/screen_body_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/auth_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/signin_radio_button.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/sub_widget/text_field_auth_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({
    this.eventDetail,
    this.isConnected,
    super.key,
  });

  Async<List<EventModel>>? eventDetail;
  final bool? isConnected;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  SharedPreferences? sharedPreferences;
  late Future<List<EventModel>> event;

  @override
  void initState() {
    super.initState();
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
                      loginAccount,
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
                            builder: (context) => ForgotPasswordScreen(
                              eventDetail: widget.eventDetail,
                            ),
                          ),
                        ),
                        child: const FittedBox(
                          child: Text(
                            forgotPasswordText,
                            style: TextStyle(
                              fontSize: forgotPasswordFont,
                              color: brown,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(gapBetweenFormsAndButton),
                FittedBox(
                  child: AuthenticationButton(
                    isColored: true,
                    isTextColored: false,
                    buttonText: signInText,
                    callBackFunction: () async {
                      final bool isLoggedIn =
                          await ApiService().authenticationApi.signIn(
                                email: _email.text,
                                password: _password.text,
                              );
                      if (isLoggedIn == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ScreenBodyConnector(
                              isGuest: true,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              incorrectEmailAndPassword,
                              style: TextStyle(color: white),
                            ),
                            backgroundColor: brown,
                          ),
                        );
                      }
                    },
                  ),
                ),
                const Gap(gapBetweenButtons),
                FittedBox(
                  child: AuthenticationButton(
                    buttonText: continueAsGuest,
                    callBackFunction: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ScreenBodyConnector(
                            isGuest: false,
                          ),
                        ),
                      );
                    },
                    isColored: false,
                    isTextColored: true,
                    fontSize: signUpTextFont,
                  ),
                ),
                const Gap(gapBetweenButtons),
                FittedBox(
                  child: AuthenticationButton(
                    buttonText: signUpText,
                    callBackFunction: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SignUpConnector(eventDetail: widget.eventDetail),
                      ),
                    ),
                    isColored: false,
                    isTextColored: true,
                    fontSize: signUpTextFont,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
