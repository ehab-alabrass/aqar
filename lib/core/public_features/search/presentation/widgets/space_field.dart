import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SpaceField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;
  final String? currentValue;

  const SpaceField({
    super.key,
    this.validator,
    required this.onChanged,
    required this.currentValue,
  });

  @override
  State<StatefulWidget> createState() {
    return _SpaceField();
  }
}

class _SpaceField extends State<SpaceField> {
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
