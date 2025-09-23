import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DescriptionFormField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String hintText;
  final String? currentValue;

  const DescriptionFormField(
      {super.key,
      required this.onChanged,
      required this.hintText,
      this.currentValue});

  @override
  State<StatefulWidget> createState() {
    return _DescriptionFormField();
  }
}

class _DescriptionFormField extends State<DescriptionFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: 300,
      maxLines: 10,
      onChanged: widget.onChanged,
      initialValue: widget.currentValue,
      decoration: InputDecoration(
          border:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
          labelText: widget.hintText),
    );
  }
}
