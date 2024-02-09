import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/features/creation_screens/create_folder_screen/create_folder_screen.dart';
import 'package:opalit_mobile/features/events_screen/event_create_screen/create_events_screen.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/event_widget/event_history_widget.dart';
import 'package:opalit_mobile/widgets/event_widget/todays_event_widget.dart';
import 'package:opalit_mobile/widgets/event_widget/upcoming_events_widget.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: const SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Gap(gapBetweenHomeScreenWidget),
              TodaysEventWidget(),
              Gap(gapBetweenHomeScreenWidget),
              UpcomingEventsWidget(),
              Gap(gapBetweenHomeScreenWidget),
              EventHistoryWidgets(),
            ],
          ),
        ),
      ),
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
                builder: (context) => const CreateEventScreen(),
              ),
            ),
            label: createEventText,
            child: const Icon(
              FontAwesomeIcons.calendarPlus,
              color: brown,
            ),
          ),
        ],
      ),
    );
  }
}
