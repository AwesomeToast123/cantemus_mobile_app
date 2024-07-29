import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/widgets/event_widgets/todays_event_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/upcoming_events_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/home_widgets/archived_items_widget.dart';
import 'package:cantemus_mobile/widgets/home_widgets/my_items_widget.dart';

class HomeScreenContent extends StatefulWidget {
  const HomeScreenContent({
    this.extractModel,
    super.key,
  });

  final EventExtractModel? extractModel;

  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreenContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: gold),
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
              TodaysEventWidget(
                eventLocation: widget.extractModel!.eventLocation,
                eventTitle: widget.extractModel!.eventTitle,
              ),
              const Gap(gapBetweenHomeScreenWidget),
              UpcomingEventsWidget(eventDetails: widget.extractModel),
              const Gap(gapBetweenHomeScreenWidget),
              MyItemsWidget(eventDetails: widget.extractModel),
              const Gap(gapBetweenHomeScreenWidget),
              ArchivedItemsWidget(eventDetails: widget.extractModel),
            ],
          ),
        ),
      ),
    );
  }
}
