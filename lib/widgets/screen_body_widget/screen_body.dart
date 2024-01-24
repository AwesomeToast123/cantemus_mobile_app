import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:opalit_mobile/features/events_screen/events_screen.dart';
import 'package:opalit_mobile/features/favorites_screen/favorites_screen.dart';
import 'package:opalit_mobile/features/home_screen/home_screen_content.dart';
import 'package:opalit_mobile/features/shared_screen/shared_screen.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/screen_body_dialog_widget.dart';
import 'package:opalit_mobile/widgets/screen_body_dialog_widget/sub_widgets/dialog_footer.dart';

class ScreenBody extends StatefulWidget {
  const ScreenBody({
    this.hasFloatingButton = false,
    super.key,
  });

  final bool hasFloatingButton;

  @override
  State<ScreenBody> createState() => _ScreenBodyState();
}

class _ScreenBodyState extends State<ScreenBody> {
  int _selectedIndex = selectIndexValue;
  final screens = [
    const HomeScreenContent(),
    const SharedScreen(),
    const FavoritesScreen(),
    const EventsScreen(),
  ];

  final headerTexts = [
    homeHeaderText,
    sharedHeaderText,
    favoriteHeaderText,
    eventsHeaderText,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      appBar: AppBar(
        backgroundColor: gold,
        automaticallyImplyLeading: false,
        title: Text(
          headerTexts[_selectedIndex],
          //widget.headerText,
          style: const TextStyle(
            color: grey,
            fontSize: fontSizeHeader,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(
              FontAwesomeIcons.rocketchat,
              color: brown,
              size: iconSizeAppBar,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: CircleAvatar(backgroundColor: brown),
          ),
        ],
      ),
      body: screens[_selectedIndex],
      floatingActionButton: _selectedIndex > selectIndexValue
          ? FloatingActionButton(
              onPressed: () => _dialogBuilder(context),
              foregroundColor: white,
              backgroundColor: brown,
              child: const Icon(
                FontAwesomeIcons.squarePlus,
              ),
            )
          : null,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: brown,
        ),
        child:  BottomNavigationBar(
        unselectedLabelStyle:
        const TextStyle(color: Colors.white, fontSize: fontSizeLabelStyle),
        fixedColor: white,
        backgroundColor: brown,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.house,
              color: white,
              size: iconSizeBotNav,
            ),
            label: emptyLabel,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.squareShareNodes,
              color: white,
              size: iconSizeBotNav,
            ),
            label: emptyLabel,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.star,
              color: white,
              size: iconSizeBotNav,
            ),
            label: emptyLabel,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.event,
              color: white,
              size: iconSizeBotNav,
            ),
            label: emptyLabel,
          ),
        ],
        onTap: (index) => setState(() => _selectedIndex = index),
        currentIndex: _selectedIndex,
      ),
      ),
    );
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return  const AlertDialog(
          backgroundColor: white,
          surfaceTintColor: Colors.transparent,
          title: Text(
            dialogTitlePlaceHolder,
            style: TextStyle(
              color: brown,
              fontWeight: FontWeight.w500,
            ),
          ),
          content: ScreenBodyDialogWidget(),
          actions: <Widget>[
            DialogFooter(),
          ],
        );
      },
    );
  }
}
