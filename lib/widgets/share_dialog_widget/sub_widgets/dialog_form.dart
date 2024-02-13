import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class DialogForm extends StatefulWidget {
  const DialogForm({super.key});

  @override
  State<DialogForm> createState() => _DialogFormState();
}

class _DialogFormState extends State<DialogForm> {
  bool empty = true;
  late TextEditingController _searchText;

  @override
  void initState() {
    super.initState();
    _searchText = TextEditingController(text: emptyLabel);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: SizedBox(
        height: searchBarHeight,
        child: TextField(
          controller: _searchText,
          onChanged: (text) {
            setState(() => text.isEmpty ? empty = true : empty = false);
          },
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.fromLTRB(
              leftPaddingDialogForm,
              topPaddingDialogForm,
              rightPaddingDialogForm,
              bottomPaddingDialogForm,
            ),
            hintText: addPeopleOrGroups,
            enabledBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(width: enabledBorderSideWidth, color: brown),
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(width: enabledBorderSideWidth, color: brown),
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
            ),
            filled: true,
            fillColor: white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radiusOfSearchBar),
              borderSide: const BorderSide(color: brown, width: borderWidth),
            ),
            hintStyle: const TextStyle(
              color: grey,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w300,
            ),
            suffixIcon: empty
                ? null
                : IconButton(
                    onPressed: () => setState(() {
                      _searchText.clear();
                      empty = true;
                    }),
                    icon: const Icon(
                      FontAwesomeIcons.solidCircleXmark,
                      color: brown,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
