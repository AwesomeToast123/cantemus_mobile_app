import 'package:cantemus_mobile/widgets/universal_widgets/date_filter_button.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/owner_button.dart';
import 'package:cantemus_mobile/widgets/universal_widgets/type_filter_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({
    required this.searchText,
    super.key,
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();

  final TextEditingController searchText;
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  bool empty = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: searchBarHeight,
          child: TextField(
            controller: widget.searchText,
            onChanged: (text) {
              setState(() => text.isEmpty ? empty = true : empty = false);
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusOfSearchBar),
                borderSide: BorderSide.none,
              ),
              hintStyle: const TextStyle(color: grey),
              prefixIcon: const Icon(
                FontAwesomeIcons.magnifyingGlass,
                color: brown,
              ),
              suffixIcon: empty
                  ? null
                  : IconButton(
                onPressed: () => setState(() {
                  widget.searchText.clear();
                  empty = true;
                }),
                icon: const Icon(
                  FontAwesomeIcons.solidCircleXmark,
                  color: brown,
                ),
              ),
              prefixIconColor: brown,
            ),
          ),
        ),
        const Gap(gapSearchBarBetweenFilter),
        const Gap(gapFilterAndButton),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: sizeBoxFilterSortWidth,
                  height: sizeBoxFilterSortHeight,
                  child: TypeFilterButton(),
                ),
                Gap(gapFilterButtonSeparator),
                SizedBox(
                  width: sizeBoxFilterSortWidth,
                  height: sizeBoxFilterSortHeight,
                  child: DateFilterButton(),
                ),
                Gap(gapFilterButtonSeparator),
                SizedBox(
                  width: sizeBoxFilterSortWidth,
                  height: sizeBoxFilterSortHeight,
                  child: OwnerButton(),
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
