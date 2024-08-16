import 'package:cantemus_mobile/api/models/users/profile_extract_model.dart';
import 'package:cantemus_mobile/misc/async.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

class WelcomeNameWidget extends StatefulWidget {
  const WelcomeNameWidget({
    required this.profileResult,
    this.isGuest,
    super.key,
  });

  final Async<ProfileExtractModel?> profileResult;
  final bool? isGuest;

  @override
  State<WelcomeNameWidget> createState() => _WelcomeNameWidgetState();
}

class _WelcomeNameWidgetState extends State<WelcomeNameWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      child: widget.profileResult.when(
        (data) {
          return widget.isGuest == true
              ? const Text(
                  welcomeGuestText,
                  style: const TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                    fontSize: fontSizeHeaderWelcome,
                  ),
                )
              : Text(
                  data!.firstName == blankText
                      ? errorNameEmptyText
                      : "$welcomeText\u{00A0}${data!.email}",
                  style: const TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                    fontSize: fontSizeHeaderWelcome,
                  ),
                );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (errorMessage) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) => _showErrorMessageSnackBar(context, errorMessage));
          return const Center(
            child: Text(appIsOfflineText),
          );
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
