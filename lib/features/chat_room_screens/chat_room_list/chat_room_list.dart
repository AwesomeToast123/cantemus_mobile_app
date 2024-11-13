import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list_content.dart';

class ChatRoomList extends StatelessWidget {
  const ChatRoomList({super.key});

  @override
  Widget build(BuildContext context)
  {
    return const Scaffold(
      body: ChatRoomListContent(),
    );
  }
}
