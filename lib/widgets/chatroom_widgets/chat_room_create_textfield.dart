import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ChatRoomCreateTextfield extends StatefulWidget {
  const ChatRoomCreateTextfield({
    required this.inputText,
    this.maxLines = 1,
    this.minLines = 1,
    this.width,
    this.height = searchBarHeight,
    super.key,
  });

  final TextEditingController inputText;
  final int maxLines;
  final int minLines;
  final double? width;
  final double? height;

  @override
  State<ChatRoomCreateTextfield> createState() =>
      _ChatRoomCreateTextfieldState();
}

class _ChatRoomCreateTextfieldState extends State<ChatRoomCreateTextfield> {
  bool empty = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          chatCreationTextChoirName,
          style: TextStyle(
            color: grey,
            fontSize: chatRoomChoirName,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Gap(gapRoomCreateTextFieldVertical),
        SizedBox(
          height: widget.height,
          child: TextField(
            onTap: () {},
            maxLines: widget.maxLines,
            minLines: widget.minLines,
            controller: widget.inputText,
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
