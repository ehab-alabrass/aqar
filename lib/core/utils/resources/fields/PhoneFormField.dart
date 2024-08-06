import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class PhoneFormField extends StatefulWidget{

  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String hintText;
  final String ? currentValue;
  final FocusNode ? nextFocusNode;
  final FocusNode ? focusNode;

  PhoneFormField({
    required this.validator,
    required this.onChanged,
    required this.currentValue,
    required this.hintText,

    this.nextFocusNode,
    this.focusNode,

  });
  @override
  State<StatefulWidget> createState() {
    return _PhoneFormField();
  }
}
class _PhoneFormField extends State<PhoneFormField>{
  @override
  Widget build(BuildContext context) {

    return TextFormField(
      maxLength: 9,
      keyboardType: TextInputType.phone,
      focusNode: widget.focusNode,
      onFieldSubmitted: (_)=>widget.nextFocusNode,
      initialValue: widget.currentValue,
      validator: widget.validator,
      onChanged: widget.onChanged,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      decoration: const InputDecoration(

      prefixIcon: Padding(padding: EdgeInsets.all(15), child: Text('+963',style: TextStyle(color: AppColors.myBlue),)),
    )
    );
  }
}