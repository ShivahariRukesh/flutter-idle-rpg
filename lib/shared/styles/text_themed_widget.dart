import 'package:flutter/material.dart';

class TextThemedWidget extends StatelessWidget {
  const TextThemedWidget._(
    this.content, {
    super.key,
    this.styleBuilder,
  });

  final String content;
  final TextStyle Function(BuildContext)? styleBuilder;

  factory TextThemedWidget.titleMedium(
    String content, {
    Key? key,
  }) {
    return TextThemedWidget._(
      content,
      key: key,
      styleBuilder: (context) =>
          Theme.of(context).textTheme.titleMedium!,
    );
  }

  factory TextThemedWidget.headlineMedium(
    String content, {
    Key? key,
  }) {
    return TextThemedWidget._(
      content,
      key: key,
      styleBuilder: (context) =>
          Theme.of(context).textTheme.headlineMedium!,
    );
  }

  factory TextThemedWidget.bodyMedium(
    String content, {
    Key? key,
  }) {
    return TextThemedWidget._(
      content,

      key: key,
      styleBuilder: (context) =>
          Theme.of(context).textTheme.bodyMedium!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      content,
      style:
          styleBuilder?.call(context) ??
          Theme.of(context).textTheme.bodyMedium!,
    );
  }
}
