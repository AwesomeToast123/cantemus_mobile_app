import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/features/creation_screens/create_folder_screen/create_folder_screen_content.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class CreateFolderBody extends StatelessWidget {
  const CreateFolderBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      appBar: AppBarWidget(headerText: createFolderAppBar),
      body: CreateFolderContent(),
    );
  }
}
