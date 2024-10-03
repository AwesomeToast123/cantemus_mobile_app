import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/welcome_name_feature/welcome_name_connector.dart';
import 'package:cantemus_mobile/widgets/event_widgets/todays_event_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/upcoming_events_widget.dart';
import 'package:cantemus_mobile/widgets/home_widgets/event_empty.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/home_widgets/archived_items_widget.dart';
import 'package:cantemus_mobile/widgets/home_widgets/my_items_widget.dart';

class HomeScreenContent extends StatefulWidget {
  const HomeScreenContent({
    this.isGuest,
    this.extractModel,
    super.key,
  });

  final EventExtractModel? extractModel;
  final bool? isGuest;

  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreenContent> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: widget.extractModel == true ? Container(
        decoration: const BoxDecoration(color: gold),
        padding: const EdgeInsets.all(paddingHomeScreen),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              WelcomeNameConnector(
                isGuest: widget.isGuest,
              ),
              const Gap(gapBetweenHomeScreenWidget),
              TodaysEventWidget(
                eventLocation: widget.extractModel?.eventLocation,
                eventTitle: widget.extractModel?.eventTitle,
                isEmpty: false,
              ),
              const Gap(gapBetweenHomeScreenWidget),
              UpcomingEventsWidget(
                eventDetails: widget.extractModel,
              ),
              const Gap(gapBetweenHomeScreenWidget),
              MyItemsWidget(
                eventDetails: widget.extractModel,
                isEmpty: false,
              ),
              const Gap(gapBetweenHomeScreenWidget),
              ArchivedItemsWidget(
                eventDetails: widget.extractModel,
                isEmpty: true,
              ),
            ],
          ),
        ),
      ) : const Center(
        child: EventEmptyScreen(),
      ),
    );
  }
}
