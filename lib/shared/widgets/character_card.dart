import 'package:flutter/material.dart';
import 'package:idle_rpg/shared/styles/text_themed_widget.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.content});

  final String content;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextThemedWidget.bodyMedium(content),
            IconButton(
              icon: Icon(Icons.arrow_circle_right_rounded),
              onPressed: () => print("Into the character"),
              style: ButtonStyle(
                iconSize: WidgetStatePropertyAll(35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
