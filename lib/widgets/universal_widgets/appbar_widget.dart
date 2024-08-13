import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_connector.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/authentication_widgets/log_out_dialog_confirmation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    required this.headerText,
    this.isLeading = false,
    this.isPop = false,
    this.isGuest = false,
    this.titleSpacingValue = titleSpacingDefaultValue,
    super.key,
  });

  final String headerText;
  final bool isPop;
  final bool isLeading;
  final bool isGuest;
  final double titleSpacingValue;

  @override
  Widget build(BuildContext context) {
    SharedPreferences? sharedPreferences;

    return AppBar(
      iconTheme: const IconThemeData(color: boldGray),
      scrolledUnderElevation: elevationShadowButton,
      backgroundColor: gold,
      automaticallyImplyLeading: isLeading,
      elevation: elevationValue,
      titleSpacing: titleSpacingValue,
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
              MaterialPageRoute(
                builder: (context) => const ChatRoomList(),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: paddingValueSeperate),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProfileScreenConnector(isGuest: isGuest),
                ),
              );
            },
            child: const Icon(
              FontAwesomeIcons.solidCircleUser,
              color: brown,
              size: profileIconAppBarSize,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: paddingValueSeperate),
          child: IconButton(
            icon: const Icon(
              FontAwesomeIcons.powerOff,
              color: brown,
              size: iconSizeAppBar,
            ),
            onPressed: () async {
              sharedPreferences = await SharedPreferences.getInstance();
              var email = sharedPreferences?.getString('email');
              var password = sharedPreferences!.get('password');

              dialogBuilderLogOut(
                context: context,
                userName: email.toString(),
                password: password.toString(),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(sizeFromHeight);
}
