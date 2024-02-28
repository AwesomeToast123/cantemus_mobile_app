import 'package:cantemus_mobile/widgets/bottom_nav_widgets/card_header.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/share_dialog_widget.dart';
import 'package:cantemus_mobile/widgets/share_dialog_widget/sub_widgets/dialog_footer.dart';

class ListItemCard extends StatefulWidget {
  const ListItemCard({
    this.title = "Choir Rehearsal",
    this.dateModified = "13-02-2023",
    this.owner = "Me",
    super.key,
  });

  final String title;
  final String dateModified;
  final String owner;

  @override
  State<ListItemCard> createState() => _ListItemCardState();
}

class _ListItemCardState extends State<ListItemCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gold,
      body: Column(
        children: [
          const FavoriteItemCardHeader(
            textStart: nameItemHeader,
            textEnd: ownerItemHeader,
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: itemCountPlaceHolderValue,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    const Gap(gapFavoriteCardSeparator),
                    Container(
                      height: containerHeight,
                      decoration: const BoxDecoration(
                        color: white,
                        borderRadius:
                            BorderRadius.all(Radius.circular(radiusOfCard)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(backgroundColor: brown),
                              const Gap(gapFavoriteCardSeparator),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: sizedBoxWidth,
                                    child: Text(
                                      widget.title,
                                      style: const TextStyle(
                                        fontSize: eventNameFont,
                                        color: brown,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(widget.dateModified),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(
                                child: Text(
                                  widget.owner,
                                  style: const TextStyle(
                                    color: charcoal,
                                    fontSize: eventDescriptionFont,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => _dialogBuilder(
                                    context, upcomingEventNamePlaceHolder),
                                icon: const Icon(
                                  FontAwesomeIcons.ellipsisVertical,
                                  color: brown,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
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
