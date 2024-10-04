import 'package:cantemus_mobile/api/models/events/event_extract_model.dart';
import 'package:cantemus_mobile/features/welcome_name_feature/welcome_name_connector.dart';
import 'package:cantemus_mobile/misc/async.dart';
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
    this.isGuest,
    this.eventResult,
    super.key,
  });

  final Async<List<EventExtractModel>>? eventResult;
  final bool? isGuest;

  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreenContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: widget.eventResult?.when(
        (data) {
          if (data.isEmpty) {
            return Container(
              height: eventListHeight,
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
                    const TodaysEventWidget(isEmpty: false),
                    const Gap(gapBetweenHomeScreenWidget),
                    const UpcomingEventsWidget(),
                    const Gap(gapBetweenHomeScreenWidget),
                    const MyItemsWidget(isEmpty: false),
                    const Gap(gapBetweenHomeScreenWidget),
                    const ArchivedItemsWidget(isEmpty: true),
                  ],
                ),
              ),
            );
          }

          return Container(
            height: eventListHeight,
            decoration: const BoxDecoration(color: gold),
            padding: const EdgeInsets.all(paddingHomeScreen),
            child: ListView.builder(
                itemCount: itemCountPlaceHolderValue,
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        WelcomeNameConnector(
                          isGuest: widget.isGuest,
                        ),
                        const Gap(gapBetweenHomeScreenWidget),
                        TodaysEventWidget(
                          eventTitle: data[index].eventTitle,
                          eventLocation: data[index].eventLocation,
                          isEmpty: false,
                        ),
                        const Gap(gapBetweenHomeScreenWidget),
                        UpcomingEventsWidget(eventDetails: data[index]),
                        const Gap(gapBetweenHomeScreenWidget),
                        MyItemsWidget(
                          isEmpty: false,
                          eventDetails: data[index],
                        ),
                        const Gap(gapBetweenHomeScreenWidget),
                        const ArchivedItemsWidget(isEmpty: true),
                      ],
                    ),
                  );
                }),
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
