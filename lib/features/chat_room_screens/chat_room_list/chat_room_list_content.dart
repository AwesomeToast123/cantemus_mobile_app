import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/chatroom_widgets/chat_creation_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/* shelved for now */

class ChatRoomListContent extends StatefulWidget {
  const ChatRoomListContent({super.key});

  @override
  State<ChatRoomListContent> createState() => _ChatRoomListContentState();
}

class _ChatRoomListContentState extends State<ChatRoomListContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: brown),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: chatRoomList),
            const Text(
              chatGroupsText,
              style: TextStyle(
                color: white,
                fontSize: fontSizeChat,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: containerPaddingChat),
              decoration: const BoxDecoration(
                color: white,
                borderRadius: BorderRadiusDirectional.only(
                  topEnd: Radius.circular(radiusCircularChat),
                  topStart: Radius.circular(radiusCircularChat),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const FloatingActionButtonWidget(
        icon: FontAwesomeIcons.squarePlus,
        function: ChatCreationScreen(),
        innerColor: gold,
      ),
    );
  }
}
