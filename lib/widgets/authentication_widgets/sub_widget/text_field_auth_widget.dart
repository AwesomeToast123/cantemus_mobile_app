import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class AuthenticationTextFieldWidget extends StatefulWidget {
  const AuthenticationTextFieldWidget({
    required this.hintText,
    required this.controller,
    required this.isPassword,
    required this.icons,
    super.key,
  });

  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final IconData icons;

  @override
  State<AuthenticationTextFieldWidget> createState() =>
      _AuthenticationTextFieldWidgetState();
}

class _AuthenticationTextFieldWidgetState
    extends State<AuthenticationTextFieldWidget> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: const BorderRadius.all(Radius.circular(radiusCircular)),
      color: white,
      elevation: elevationShadowForm,
      shadowColor: charcoal,
      child: TextField(
        obscureText: widget.isPassword ? isObscure : isObscure = false,
        autocorrect: widget.isPassword,
        controller: widget.controller,
        decoration: InputDecoration(
          fillColor: white,
          hintText: widget.hintText,
          hintStyle: const TextStyle(color: grey),
          prefixIcon: Icon(widget.icons, color: brown),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() => isObscure = !isObscure);
                  },
                  icon: const Icon(FontAwesomeIcons.eye, color: brown))
              : null,
          contentPadding: const EdgeInsets.symmetric(
            vertical: paddingInsetsVertical,
            horizontal: paddingInsetsHorizontal,
          ),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radiusCircular)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: white, width: enabledBorderSideWidth),
            borderRadius: BorderRadius.all(Radius.circular(radiusCircular)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: white, width: enabledBorderSideWidth),
            borderRadius: BorderRadius.all(Radius.circular(radiusCircular)),
          ),
        ),
      ),
    );
  }
}
