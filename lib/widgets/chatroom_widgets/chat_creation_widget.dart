import 'package:cantemus_mobile/widgets/chatroom_widgets/chat_room_create_textfield.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:flutter/material.dart';


class ChatCreationScreen extends StatefulWidget {
  const ChatCreationScreen({super.key});

  @override
  State<ChatCreationScreen> createState() => _ChatCreationScreenState();
}

class _ChatCreationScreenState extends State<ChatCreationScreen> {

  final TextEditingController _chatRoomName = TextEditingController();

  @override
  void dispose() {
    _chatRoomName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const ImagePickWidget(text: "Select Chatroom Widget"),
          ChatRoomCreateTextfield(inputText: _chatRoomName),
        ],
      ),
    );
  }
}
