import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RoomField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;
  final String? currentValue;

  const RoomField({
    super.key,
    this.validator,
    required this.onChanged,
    required this.currentValue,
  });

  @override
  State<StatefulWidget> createState() {
    return _RoomField();
  }
}

class _RoomField extends State<RoomField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.text,
      initialValue: widget.currentValue,
      validator: widget.validator,
      onChanged: widget.onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }
}
