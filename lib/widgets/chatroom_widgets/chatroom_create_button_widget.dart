import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class ChatroomCreateButtonWidget extends StatelessWidget {
  const ChatroomCreateButtonWidget({
    required this.buttonText,
    required this.callBackFunction,
    required this.isTextColored,
    this.isColored = true,
    this.fontSize,
    super.key,
  });

  final String buttonText;
  final VoidCallback callBackFunction;
  final bool isColored;
  final double? fontSize;
  final bool isTextColored;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonHeightCreationChat,
      width: context.screenWidth,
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
