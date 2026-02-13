import 'package:flutter/material.dart';
import 'package:idle_rpg/screens/home.dart';
import 'package:idle_rpg/theme.dart';

void main() async {
  // GoogleFonts may need the Flutter binding initialized before it’s used, and your theme (which calls GoogleFonts.*) is being created before Flutter is fully initialized.

  // Even if you're not using async code, adding:
  // WidgetsFlutterBinding.ensureInitialized();
  // is safe (it’s idempotent) and fixes most binding-related issues.
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MaterialApp(
      home: Home(),
      title: 'Idle RPG',
      theme: buildPrimaryTheme(),
    ),
  );
}
