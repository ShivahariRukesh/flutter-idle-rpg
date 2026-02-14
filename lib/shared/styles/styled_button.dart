import 'package:flutter/material.dart';
import 'package:idle_rpg/shared/styles/text_themed_widget.dart';
import 'package:idle_rpg/theme.dart';

class StyledButton extends StatelessWidget {
  const StyledButton({
    super.key,
    required this.onPressed,
    this.buttonText,
  });

  final void Function() onPressed;
  final String? buttonText;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: this.onPressed,

      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.primaryColor,
              AppColor.secondaryColor,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          border: BoxBorder.all(
            color: AppColor.hightlightColor,
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(40),
          ),
        ),
        child: TextThemedWidget.bodyMedium(
          this.buttonText ?? "Null",
        ),
      ),
    );
  }
}
