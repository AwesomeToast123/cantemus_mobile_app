import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({
    required this.hintText,
    required this.controller,
    super.key,
  });

  final String hintText;
  final TextEditingController controller;

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: const BorderRadius.all(Radius.circular(radiusCircular)),
      elevation: elevationShadowForm,
      shadowColor: charcoal,
      child: TextField(
        controller: widget.controller,
        decoration: InputDecoration(
          fillColor: white,
          hintText: widget.hintText,
          hintStyle: const TextStyle(color: grey),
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
