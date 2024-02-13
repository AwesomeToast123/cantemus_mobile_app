import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/share_dialog_widget.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_footer.dart';

class EventPieces extends StatelessWidget {
  const EventPieces({
    required this.title,
    required this.description,
    required this.image,
    super.key,
  });

  final String title;
  final String description;
  final String image;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: itemCountHolder,
        itemBuilder: (context, index) {
          return Column(
            children: [
              const Gap(gapFavoriteCardSeparator),
              Container(
                height: containerHeight,
                decoration: const BoxDecoration(
                  color: gold,
                  borderRadius: BorderRadius.all(Radius.circular(radiusOfCard)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: brown,
                          maxRadius: circularRadiusPiece,
                        ),
                        Gap(gapFavoriteCardSeparator),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: sizedBoxWidth,
                              child: Text(
                                upcomingEventNamePlaceHolder,
                                style: TextStyle(
                                  fontSize: fontSizeNamePiece,
                                  color: brown,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              pieceDescriptionPlaceHolder,
                              style: TextStyle(
                                color: charcoal,
                                fontWeight: FontWeight.w700,
                                fontSize: fontSizeDescriptionPiece,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () =>
                          _dialogBuilder(context, upcomingEventNamePlaceHolder),
                      icon: const Icon(
                        FontAwesomeIcons.ellipsisVertical,
                        color: brown,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        });
  }

  Future<void> _dialogBuilder(BuildContext context, String title) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: white,
          surfaceTintColor: Colors.transparent,
          title: Text(
            '$shareDialogString' '$title',
            style: const TextStyle(
              color: brown,
              fontWeight: FontWeight.w500,
              height: 2,
            ),
          ),
          content: const ScreenBodyDialogWidget(),
          actions: const <Widget>[
            DialogFooter(),
          ],
        );
      },
    );
  }
}
