import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/extension/extension_events.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_history_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/todays_event_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/upcoming_events_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.eventResult?.when(
        (data) {
          if (data.isEmpty) {
            return SingleChildScrollView(
              child: Container(
                height: context.screenHeight,
                decoration: const BoxDecoration(color: gold),
                padding: const EdgeInsets.all(paddingHomeScreen),
                child: const Column(
                  children: [
                    Gap(gapBetweenHomeScreenWidget),
                    TodaysEventWidget(
                      eventTitle: titleText,
                      eventLocation: todaysEventText,
                      isEmpty: true,
                      isHome: false,
                    ),
                    Gap(gapBetweenHomeScreenWidget),
                    UpcomingEventsWidget(isHome: false),
                    Gap(gapBetweenHomeScreenWidget),
                    EventHistoryWidgets(),
                  ],
                ),
              ),
            );
          }

          return SizedBox(
            height: context.screenHeight,
            child: ListView.builder(
              itemCount: itemCountPlaceHolderValue,
              itemBuilder: (context, index) {
                return SingleChildScrollView(
                  child: Container(
                    height: eventListHeight,
                    decoration: const BoxDecoration(color: gold),
                    padding: const EdgeInsets.all(paddingHomeScreen),
                    child: Column(
                      children: [
                        const Gap(gapBetweenHomeScreenWidget),
                        TodaysEventWidget(
                          eventTitle: data[index].eventTitle,
                          eventLocation: data[index].eventLocation,
                          isEmpty: false,
                          isHome: false,
                        ),
                        const Gap(gapBetweenHomeScreenWidget),
                        UpcomingEventsWidget(
                          eventDetails: data[index],
                          isHome: false,
                        ),
                        const Gap(gapBetweenHomeScreenWidget),
                        const EventHistoryWidgets(),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackBar(context, errorMessage));
          return const Center(child: Text(blankText));
        },
      ),
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? blankText)),
    );
  }
}
