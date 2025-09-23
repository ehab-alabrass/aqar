import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpElementField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;

  final String? currentValue;
  final FocusNode? nextFocusNode;
  final FocusNode? focusNode;

  OtpElementField({
    required this.validator,
    required this.onChanged,
    required this.currentValue,
    this.nextFocusNode,
    this.focusNode,
  });

  @override
  State<StatefulWidget> createState() {
    return _OtpElementField();
  }
}

class _OtpElementField extends State<OtpElementField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextFormField(
        onChanged: widget.onChanged,
        validator: widget.validator,
        initialValue: widget.currentValue,
        focusNode: widget.focusNode,
        onFieldSubmitted: (_) => widget.nextFocusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: InputDecoration(
            hintText: "-",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(0.0),
            )),
      ),
    );
  }
}
