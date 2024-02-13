import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list_content.dart';
import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/features/creation_screens/create_piece_screen/create_piece.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ChatRoomList extends StatelessWidget {
  const ChatRoomList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const ChatRoomListContent(),
      floatingActionButton: SpeedDial(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusFloatingButton)),
        ),
        backgroundColor: brown,
        icon: FontAwesomeIcons.squarePlus,
        overlayColor: null,
        overlayOpacity: overlayOpacity,
        children: [
          SpeedDialChild(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateFolderScreen(),
              ),
            ),
            child: const Icon(
              FontAwesomeIcons.folder,
              color: brown,
            ),
            label: createFolderAppBar,
          ),
          SpeedDialChild(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePiece(),
              ),
            ),
            label: createPieceAppBar,
            child: const Icon(
              FontAwesomeIcons.squarePlus,
              color: brown,
            ),
          ),
        ],
      ),
    );
  }
}
