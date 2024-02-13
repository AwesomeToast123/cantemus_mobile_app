import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class AuthenticationButton extends StatelessWidget {
  const AuthenticationButton({
    super.key,
    this.email,
    this.password,
    required this.buttonText,
    required this.callBackFunction,
    required this.isColored,
    required this.isTextColored,
    this.fontSize = 25,
  });

  final String? email;
  final String? password;
  final String buttonText;
  final VoidCallback callBackFunction;
  final bool isColored;
  final double? fontSize;
  final bool isTextColored;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthSignInButton,
      height: heightSignInButton,
      child: ElevatedButton(
        onPressed: callBackFunction,
        style: ElevatedButton.styleFrom(
          backgroundColor: isColored ? brown : white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderSignInCircular),
          ),
          shadowColor: charcoal,
          elevation: elevationShadowButton,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: sizedIconWidth),
            Center(
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: fontSize,
                  color: isTextColored ? brown : white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
