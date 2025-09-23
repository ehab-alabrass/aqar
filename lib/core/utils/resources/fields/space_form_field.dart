import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SpaceFormField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? currentValue;

  const SpaceFormField({
    super.key,
    required this.validator,
    required this.onChanged,
    required this.currentValue,
  });

  @override
  State<StatefulWidget> createState() {
    return _SpaceFormField();
  }
}

class _SpaceFormField extends State<SpaceFormField> {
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
