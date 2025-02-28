import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/appbar_widget.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/create_item_screen.dart';
import 'package:flutter/material.dart';

class CreateItemScreenBody extends StatelessWidget {
  const CreateItemScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: gold,
      appBar: AppBarWidget(headerText: createItemAppBar),
      body: CreateItemScreen(uuid: '',),
    );
  }
}





