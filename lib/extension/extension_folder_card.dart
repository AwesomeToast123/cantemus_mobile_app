import 'package:cantemus_mobile/widgets/folder_content_widgets/folder_card_widget.dart';

extension ExtensionFolderCard on  FolderCardWidget{
  String truncateWithEllipsis(String text) {
    return  text.length > 10 ? '${text.substring(0, 15)}...' : '${text}...';
  }
}