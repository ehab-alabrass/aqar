import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PriceFormField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String? currentValue;

  const PriceFormField({
    super.key,
    required this.validator,
    required this.onChanged,
    required this.currentValue,
  });

  @override
  State<StatefulWidget> createState() {
    return _PriceFormField();
  }
}

class _PriceFormField extends State<PriceFormField> {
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
