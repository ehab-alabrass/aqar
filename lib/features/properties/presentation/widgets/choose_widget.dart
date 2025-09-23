import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TypeComponent extends StatelessWidget {
  final double width;
  final VoidCallback onPressed;
  final String text;
  final bool state;

  const TypeComponent(
      {super.key,
      required this.width,
      required this.onPressed,
      required this.text,
      required this.state});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: width / 60),
        child: Container(
            decoration: BoxDecoration(
                color: state ? Colors.green : Colors.grey,
                borderRadius: BorderRadius.circular(26)),
            width: width / 3,
            child: TextButton(
              onPressed: onPressed,
              child: Text(
                text,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            )));
  }
}
