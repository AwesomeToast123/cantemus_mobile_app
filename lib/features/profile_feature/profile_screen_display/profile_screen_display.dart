import 'dart:io';

import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:cantemus_mobile/features/profile_feature/profile_screen_display/profile_screen_update.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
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
      body: widget.eventDetail?.when(
        (data) {
          return SingleChildScrollView(
            reverse: true,
            child: Container(
              padding: const EdgeInsets.all(paddingProfileScreen),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: radiusSize,
                    backgroundColor: white,
                    child: data.first.image != null
                        ? Image.file(data.first.image as File)
                        : const Center(
                            child: Icon(
                              FontAwesomeIcons.image,
                              color: brown,
                              size: iconSizeImage,
                            ),
                          ),
                  ),
                  const Text(firstNameText),
                  const Gap(gapTextFieldSeparatorImage),
                  const Text(lastNameText),
                  const Gap(gapTextFieldSeparator),
                  const Text(emailText),
                  const Gap(gapTextFieldSeparator),
                  const Text(voiceRange),
                  const Gap(gapTextFieldSeparator),
                  const Text(addressText),
                  const Gap(gapTextFieldSeparator),
                  const Text(presentationText),
                  const Gap(gapTextFieldSeparator),
                  const Text(birthdayText),
                  const Gap(gapTextFieldSeparator),
                  const Text(createdAtText),
                  const Gap(gapTextFieldSeparator),
                  const Text(tagsItemHeader),
                  const Gap(gapTextFieldSeparator),
                  const Text(labelItemHeader),
                  UniversalButton(
                    text: updateProfile,
                    function: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileScreenContent(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackBar(context, errorMessage));
          return const Center(child: Text("Error"));
        },
      ),
    );
  }

  void _showErrorMessageSnackBar(BuildContext context, String? errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage ?? "")),
    );
  }
}
