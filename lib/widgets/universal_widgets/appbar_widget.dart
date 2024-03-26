import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list.dart';
import 'package:cantemus_mobile/features/profile_screen/profile_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    required this.headerText,
    this.isPop = false,
    super.key,
  });

  final String headerText;
  final bool isPop;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back,
          color: boldGray,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      iconTheme: const IconThemeData(color: grey),
      scrolledUnderElevation: elevationShadowButton,
      backgroundColor: gold,
      automaticallyImplyLeading: false,
      elevation: 0.0,
      titleSpacing: 10.0,
      title: Text(
        headerText,
        style: const TextStyle(
          color: boldGray,
          fontSize: fontSizeHeader,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: paddingValueSeperate),
          child: IconButton(
            icon: const Icon(
              FontAwesomeIcons.rocketchat,
              color: brown,
              size: iconSizeAppBar,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatRoomList()),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: paddingValueSeperate),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            ),
            child: const CircleAvatar(backgroundColor: brown),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(sizeFromHeight);
}
