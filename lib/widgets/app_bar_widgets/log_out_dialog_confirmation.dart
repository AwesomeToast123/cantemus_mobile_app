import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/authentication_feature/sign_in_feature/sign_in_connector.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';

dialogBuilderLogOut({
  required BuildContext context,
  required String userName,
  required String password,
}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.all(paddingCreateEvents),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(radiusCircularCreateEvents),
            ),
          ),
          height: heightDialogCreateEvents,
          child: const Text(
            confirmationLogout,
            style: TextStyle(
              color: boldGray,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  confirmationNoText,
                  style: TextStyle(
                    color: boldGray,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  ApiService().usersApi.logOut();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SignInConnector()),
                  );
                },
                child: const Text(
                  confirmationYesText,
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
