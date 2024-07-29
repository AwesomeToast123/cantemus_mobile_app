import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/events_screen_feature/event_create_screen/create_events_body.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/widgets/event_widgets/event_history_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/todays_event_widget.dart';
import 'package:cantemus_mobile/widgets/event_widgets/upcoming_events_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/floating_action_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Positioned(
                    child: Container(
                      height: eventListHeight,
                      decoration: const BoxDecoration(color: gold),
                      padding: const EdgeInsets.all(paddingHomeScreen),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            const Gap(gapBetweenHomeScreenWidget),
                            TodaysEventWidget(
                              eventTitle: data[index].eventTitle,
                              eventLocation: data[index].eventLocation,
                            ),
                            const Gap(gapBetweenHomeScreenWidget),
                            UpcomingEventsWidget(eventDetails: data[index]),
                            const Gap(gapBetweenHomeScreenWidget),
                            const EventHistoryWidgets(),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    right: rightPositionEventList,
                    top: topPositionEventList,
                    child: FloatingActionButtonWidget(
                      icon: FontAwesomeIcons.squarePlus,
                      function: CreateEventsBody(),
                      innerColor: gold,
                    ),
                  ),
                ],
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackbar(context, errorMessage));
          return const Center(child: Text(""));
        },
      ),
    );
  }

  void _showErrorMessageSnackbar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? "")),
    );
  }
}
