import 'package:cantemus_mobile/features/chat_room_screens/chat_room_list/chat_room_list.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_connector.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SearchBarLandscape extends StatefulWidget {
  const SearchBarLandscape({
    required this.isGuest,
    super.key,
  });

  final bool isGuest;

  @override
  State<SearchBarLandscape> createState() => _SearchBarLandscapeState();
}

class _SearchBarLandscapeState extends State<SearchBarLandscape> {
  bool empty = true;

  TextEditingController searchText = TextEditingController();

  @override
  void dispose() {
    searchText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: searchBarHeightLandScape,
          width: searchBarWidthLandScape,
          child: TextField(
            controller: searchText,
            onChanged: (text) {
              setState(() => text.isEmpty ? empty = true : empty = false);
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(searchBarLandScapeRadius),
                borderSide: BorderSide.none,
              ),
              hintStyle: const TextStyle(color: grey),
              prefixIcon: const Icon(
                FontAwesomeIcons.magnifyingGlass,
                color: brown,
              ),
              suffixIcon: empty
                  ? null
                  : IconButton(
                      onPressed: () => setState(() {
                        searchText.clear();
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
        ),
        const Gap(gapSearchBarLandScapeIconSeparator),
        Container(
          width: searchBarLandScapeIconWidth,
          height: searchBarLandScapeIconHeight,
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
        const Gap(gapLandScapeSeparator),
        Container(
          width: searchBarLandScapeIconWidth,
          height: searchBarLandScapeIconHeight,
          padding: const EdgeInsets.only(right: paddingValueSeperate),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreenConnector(
                  isGuest: false,
                ),
              ),
            ),
            child: const Icon(
              FontAwesomeIcons.solidCircleUser,
              color: brown,
              size: profileIconAppBarSize,
            ),
          ),
        ),
      ],
    );
  }
}
