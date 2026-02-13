import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      appBar: AppBar(
        title: Text("Idle RPG"),
        backgroundColor: Color.fromARGB(199, 202, 166, 48),
      ),

      body: SizedBox.expand(
        child: Container(
          padding: EdgeInsets.all(20),
          color: Colors.black,
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Character List",
                style: TextStyle(color: Colors.white),
              ),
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
