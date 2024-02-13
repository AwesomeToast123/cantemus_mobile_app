import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class OtpTextFieldWidget extends StatelessWidget {
  const OtpTextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: otpTextFieldHeight,
          width: otpTextFieldWidth,
          child: TextField(
            decoration: const InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.never,
              hintText: otpHintText,
              hintStyle: TextStyle(fontSize: fontSizeOtp, color: grey),
              fillColor: white,
              filled: true,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              enabledBorder: OutlineInputBorder(
                borderSide:
                    BorderSide(color: grey, width: enabledBorderSideWidth),
                borderRadius: BorderRadius.all(Radius.circular(radiusCircular)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide:
                    BorderSide(color: white, width: enabledBorderSideWidth),
                borderRadius: BorderRadius.all(Radius.circular(radiusCircular)),
              ),
            ),
            onChanged: (value) {
              if (value.length == 1) {
                FocusScope.of(context).nextFocus();
              }
            },
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.merge(const TextStyle(color: grey)),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [
              LengthLimitingTextInputFormatter(limitTextinputFormatter),
              FilteringTextInputFormatter.digitsOnly,
            ],
          ),
        ),
      ],
    );
  }
}
