import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/themes.dart';

/* shelved for now */

class ChatRoomListContent extends StatefulWidget {
  const ChatRoomListContent({super.key});

  @override
  State<ChatRoomListContent> createState() => _ChatRoomListContentState();
}

class _ChatRoomListContentState extends State<ChatRoomListContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: brown),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 100),
          const Text(
            "Chat Groups",
            style: TextStyle(
              color: white,
              fontSize: 40,
              fontWeight: FontWeight.w700,
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 710),
            decoration: const BoxDecoration(
              color: white,
              borderRadius: BorderRadiusDirectional.only(
                topEnd: Radius.circular(15),
                topStart: Radius.circular(15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
