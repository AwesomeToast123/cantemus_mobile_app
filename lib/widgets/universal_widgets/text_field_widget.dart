import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';

class TextFieldProfileWidget extends StatefulWidget {
  const TextFieldProfileWidget({
    required this.isAddable,
    required this.inputText,
    required this.headerText,
    this.width,
    this.height = searchBarHeight,
    this.maxLines = 1,
    this.minLines = 1,
    super.key,
  });

  final bool isAddable;
  final String headerText;
  final TextEditingController inputText;
  final int maxLines;
  final int minLines;
  final double? width;
  final double? height;

  @override
  State<TextFieldProfileWidget> createState() => _TextFieldProfileWidgetState();
}

class _TextFieldProfileWidgetState extends State<TextFieldProfileWidget> {
  bool empty = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.headerText,
          style: const TextStyle(
            color: charcoal,
            fontSize: 16,
          ),
        ),
        SizedBox(
          height: widget.height,
          child: TextField(
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            maxLines: widget.maxLines,
            minLines: widget.minLines,
            controller: widget.inputText,
            onChanged: (text) {
              setState(() => text.isEmpty ? empty = true : empty = false);
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusOfSearchBar),
                borderSide: BorderSide.none,
              ),
              hintStyle: const TextStyle(color: grey),
              suffixIcon: empty
                  ? null
                  : IconButton(
                      onPressed: () => setState(() {
                        widget.inputText.clear();
                        empty = true;
                      }),
                      icon: const Icon(
                        FontAwesomeIcons.solidCircleXmark,
                        color: brown,
                      ),
                    ),
              prefixIconColor: brown,
            ),
          ),
        )
      ],
    );
  }
}
