import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class OfflineNotificationWidget extends StatelessWidget {
  const OfflineNotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      body: Padding(
        padding: EdgeInsets.only(right: paddingOfflineScreen),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                FontAwesomeIcons.wifi,
                color: brown,
                size: offlineIconSize,
              ),
              Gap(gapOfflineHeader),
              Padding(
                padding: EdgeInsets.all(paddingOfflineFirstText),
                child: Text(
                  textAlign: TextAlign.center,
                  unableToConnectToTheInternetText,
                  style: TextStyle(
                    fontSize: fontSizeAuthSuccess,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(paddingOfflineSecondText),
                child:  Text(
                  textAlign: TextAlign.center,
                  appIsOfflineRecommendations,
                  style: TextStyle(
                    fontSize: fontSizeGuestSection,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),
              ),
              Gap(gapOfflineAuthentication),
            ],
          ),
        ),
      ),
    );
  }
}
