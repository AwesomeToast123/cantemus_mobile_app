import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/chatroom_widgets/chat_room_create_textfield.dart';
import 'package:cantemus_mobile/widgets/chatroom_widgets/chatroom_add_members.dart';
import 'package:cantemus_mobile/widgets/chatroom_widgets/chatroom_create_button_widget.dart';
import 'package:cantemus_mobile/widgets/chatroom_widgets/chatroom_select_choir_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/image_picker_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/tag_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChatCreationScreen extends StatefulWidget {
  const ChatCreationScreen({super.key});

  @override
  State<ChatCreationScreen> createState() => _ChatCreationScreenState();
}

class _ChatCreationScreenState extends State<ChatCreationScreen> {
  final TextEditingController _chatRoomName = TextEditingController();
  final TextEditingController _addMembers = TextEditingController();

  final List<String> _valuesMembers = [];

  @override
  void dispose() {
    _chatRoomName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: SingleChildScrollView(
        child: Container(
          height: heightChatCreation,
          padding: const EdgeInsets.all(chatRoomCreatePadding),
          child: Column(
            children: [
              const ImagePickWidget(text: addChoirChatImage),
              const Gap(gapChatCreateButtonSeparator),
              ChatRoomCreateTextfield(inputText: _chatRoomName),
              const Gap(gapChatCreateButtonSeparator),
              TagFormWidget(
                textInput: _addMembers,
                header: addMembersText,
                inputValues: _valuesMembers,
                textColor: grey,
                textFontWeight: FontWeight.bold,
              ),
              const Gap(gapChatCreateButtonSeparator),
              const Text(orTextChatCreation),
              const Expanded(
                child: ChatroomSelectChoirWidget(),
              ),
              const Gap(gapChatCreateButtonSeparator),
              ChatroomCreateButtonWidget(
                buttonText: createGroupChatTextButton,
                callBackFunction: () => {},
                isTextColored: false,
                fontSize: fontSizeChatCreateButton,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
