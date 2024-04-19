import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/features/events_screen/event_create_screen/create_events_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/event_widget/event_history_widget.dart';
import 'package:cantemus_mobile/widgets/event_widget/todays_event_widget.dart';
import 'package:cantemus_mobile/widgets/event_widget/upcoming_events_widget.dart';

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
        height: eventListHeight,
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
      floatingActionButton: const FloatingActionButtonWidget(
        icon: FontAwesomeIcons.squarePlus,
        function: CreateEventScreen(),
        innerColor: gold,
      ),
    );
  }
}
