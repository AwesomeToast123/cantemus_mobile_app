import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FloatingActionButtonWidget extends StatelessWidget {
  const FloatingActionButtonWidget({
    required this.widget,
    required this.innerColor,
    required this.icon,
    super.key,
  });

  final Widget widget;
  final Color innerColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => widget,
        ),
      ),
      child: Icon(
        FontAwesomeIcons.squarePlus,
        color: innerColor,
      ),
    );
  }
}
