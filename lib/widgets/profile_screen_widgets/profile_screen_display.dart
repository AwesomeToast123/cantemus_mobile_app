import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/profile_screen_widgets/profile_screen_update.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/universal_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class ProfileScreenDisplay extends StatefulWidget {
  const ProfileScreenDisplay({
    this.eventDetail,
    super.key,
  });

  final Async<List<ProfileExtractModel>>? eventDetail;

  @override
  State<ProfileScreenDisplay> createState() => _ProfileScreenDisplayState();
}

class _ProfileScreenDisplayState extends State<ProfileScreenDisplay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Center(
          child: SizedBox(
            height: sizedBoxListHeight,
            child: Column(
              children: [
                const CircleAvatar(
                  radius: radiusSize,
                  backgroundColor: white,
                  child: Center(
                    child: Icon(
                      FontAwesomeIcons.image,
                      color: brown,
                      size: iconSizeImage,
                    ),
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: charcoal,
                      fontSize: createEventFontSize,
                    ),
                    children: [
                       TextSpan(
                         text:lastNameText,
                       ),
                       TextSpan(
                        text: stringSpacer,
                      ),
                      TextSpan(
                        text: stringSpacer,
                      ),
                      TextSpan(
                        text: firstNameText,
                      )
                    ],
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  emailText,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  voiceRange,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  addressText,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  presentationText,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  birthdayText,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  createdAtText,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  tagsItemHeader,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                const Text(
                  labelItemHeader,
                  style: TextStyle(
                    color: charcoal,
                    fontSize: createEventFontSize,
                  ),
                ),
                const Gap(gapTextFieldSeparator),
                UniversalButton(
                  text: updateProfile,
                  function: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreenUpdate(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
