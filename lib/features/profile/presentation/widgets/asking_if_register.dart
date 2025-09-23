import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AskingIfRegister extends StatelessWidget {
  final String mainText;
  final String buttonText;
  final VoidCallback onPressed;

  const AskingIfRegister(
      {super.key,
      required this.mainText,
      required this.buttonText,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(mainText),
        TextButton(onPressed: onPressed, child: Text(buttonText)),
      ],
    );
  }
}
