import 'dart:io';
import 'package:cantemus_mobile/api/api_service.dart';
import 'package:cantemus_mobile/features/creation_feature/create_folder_screen/create_folder_screen.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/dialog_success_widget.dart';
import 'package:file_picker/file_picker.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';

class BottomModalSheet extends StatefulWidget {
  const BottomModalSheet({
    super.key,
    required this.context,
  });

  final BuildContext context;

  @override
  State<BottomModalSheet> createState() => _BottomModalSheetState();
}

class _BottomModalSheetState extends State<BottomModalSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(paddingBottomModalSheet),
      child: Wrap(
        children: [
          ListTile(
            leading: const Icon(FontAwesomeIcons.solidFile),
            title: const Text(uploadFileText),
            onTap: () async {
              FilePickerResult? result = await FilePicker.platform.pickFiles();
              if (result != null) {
                File file = File(result.files.single.path!);
                bool isUploaded = await ApiService()
                    .itemUploadApi
                    .uploadItem(file, file.path);
                if (isUploaded) {
                  showDialog(
                    context: widget.context,
                    builder: (context) {
                      return DialogSuccessWidget(
                        isSuccess: true,
                        successMessage: successMessageUpload,
                      );
                    },
                  );
                } else {
                  showDialog(
                    context: widget.context,
                    builder: (context) {
                      return DialogSuccessWidget(
                        isSuccess: false,
                        failedMessage: failedMessageUpload,
                      );
                    },
                  );
                }
              }
            },
          ),
          ListTile(
            leading: const Icon(FontAwesomeIcons.solidFolder),
            title: const Text(createFolderText),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateFolderScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
