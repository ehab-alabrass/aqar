import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PriceField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;
  final String? currentValue;

  const PriceField({
    super.key,
    this.validator,
    required this.onChanged,
    required this.currentValue,
  });

  @override
  State<StatefulWidget> createState() {
    return _PriceField();
  }
}

class _PriceField extends State<PriceField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(),
      keyboardType: TextInputType.number,
      initialValue: widget.currentValue,
      validator: widget.validator,
      onChanged: widget.onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }
}
