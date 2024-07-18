import 'package:cantemus_mobile/features/creation_feature/create_piece_screen/create_piece_screen_content.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class CreatePieceBody extends StatelessWidget {
  const CreatePieceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      appBar: AppBarWidget(headerText: createPieceAppBar),
      body: CreatePieceContent(),
    );
  }
}
