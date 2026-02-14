import 'package:flutter/material.dart';
import 'package:idle_rpg/shared/styles/styled_button.dart';
import 'package:idle_rpg/shared/styles/text_themed_widget.dart';
import 'package:idle_rpg/shared/widgets/character_card.dart';
import 'package:idle_rpg/theme.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final List characters = [
      "rem",
      "sem",
      "gem",
      "hem",
      "vem",
      "nem",
      "tem",
    ];
    return Scaffold(
      appBar: AppBar(
        title: TextThemedWidget.titleMedium("Idle RPG"),
      ),

      body: SizedBox.expand(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ListView.builder(
                  // scrollDirection: Axis.horizontal,
                  itemCount: characters.length,
                  itemBuilder: (_, index) {
                    return (CharacterCard(
                      content: characters[index],
                    ));
                  },
                ),
              ),
              StyledButton(
                onPressed: () => print(
                  "Hello There create a new character",
                ),
                buttonText: "Create a new character",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
