import 'package:flutter/material.dart';

// PlaceholderScreen is a simple, reusable widget.
// Its purpose is to act as a temporary stand-in for screens that have not yet been built.
// This is a common and useful practice in app development.
class PlaceholderScreen extends StatelessWidget {
  // It takes a `title` which it displays on the screen.
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // It simply displays the title in the center of the screen with a large font.
    return Center(
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
