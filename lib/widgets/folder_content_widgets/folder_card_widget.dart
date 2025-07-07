import 'package:cantemus_mobile/extension/extension_folder_card.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class FolderCardWidget extends StatelessWidget {
  const FolderCardWidget({
    required this.folderTitle,
    super.key,
  });

  final String folderTitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(FontAwesomeIcons.solidFolder, color: brown),
        const Gap(gapFolderCardWindow),
        Text(
          truncateWithEllipsis(folderTitle),
          style: const TextStyle(
            color: brown,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
