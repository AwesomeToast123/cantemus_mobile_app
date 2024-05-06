import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_landscape.dart';
import 'package:cantemus_mobile/features/favorites_screen/favorites_screen_portrait.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OrientationBuilder(builder: (context, orientation) {
        return orientation == Orientation.portrait
            ? const FavoritesScreenPortrait()
            : const FavoritesScreenLandscape();
      }),
    );
  }
}
