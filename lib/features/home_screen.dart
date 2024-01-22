import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/home_widgets/archived_items_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/my_items_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/todays_event_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/upcoming_events_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: gold,
        automaticallyImplyLeading: false,
        title: const Text(
          homeHeaderText,
          style: TextStyle(
            color: grey,
            fontSize: fontSizeHeader,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(FontAwesomeIcons.magnifyingGlass,
                color: brown, size: iconSizeAppBar),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: Icon(FontAwesomeIcons.rocketchat,
                color: brown, size: iconSizeAppBar),
          ),
          Padding(
            padding: EdgeInsets.only(right: paddingValueSeperate),
            child: CircleAvatar(backgroundColor: brown),
          ),
        ],
      ),
      backgroundColor: gold,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(paddingHomeScreen),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    welcomePlaceholder,
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                      fontSize: fontSizeHeaderWelcome,
                    ),
                  ),
                ),
                const Gap(gapBetweenHomeScreenWidget),
                const TodaysEventWidget(),
                const Gap(gapBetweenHomeScreenWidget),
                const UpcomingEventsWidget(),
                const Gap(gapBetweenHomeScreenWidget),
                const MyItemsWidget(),
                const Gap(gapBetweenHomeScreenWidget),
                const ArchivedItemsWidget(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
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
        ],
      ),
    );
  }
}
