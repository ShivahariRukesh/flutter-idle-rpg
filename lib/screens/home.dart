import 'package:flutter/material.dart';
import 'package:idle_rpg/shared/styles/text_themed_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      appBar: AppBar(title: Text("Idle RPG")),

      body: SizedBox.expand(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              TextThemedWidget.titleMedium(
                "Character List",
              ),
              TextThemedWidget.headlineMedium(
                "Character List",
              ),
              TextThemedWidget.bodyMedium("Character List"),
              FilledButton(
                onPressed: () =>
                    print("Pressend something"),
                child: Text("Create New Character"),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
