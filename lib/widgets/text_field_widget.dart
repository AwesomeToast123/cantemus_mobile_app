import 'package:flutter/material.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({
    required this.isAddable,
    super.key,
  });

  final bool isAddable;

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final TextEditingController _input = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [],
    );
  }
}
