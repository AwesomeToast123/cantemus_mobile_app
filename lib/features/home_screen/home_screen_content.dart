import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:opalit_mobile/misc/constants.dart';
import 'package:opalit_mobile/misc/themes.dart';
import 'package:opalit_mobile/widgets/home_widgets/archived_items_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/my_items_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/todays_event_widget.dart';
import 'package:opalit_mobile/widgets/home_widgets/upcoming_events_widget.dart';

class HomeScreenContent extends StatefulWidget {
  const HomeScreenContent({super.key});

  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreenContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: gold,
          ),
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
    );
  }
}
