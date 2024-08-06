import 'package:flutter/material.dart';

class InternationalIdFormField extends StatefulWidget{
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String hintText;
  final String ? currentValue;

  const InternationalIdFormField({super.key, required this.onChanged, required this.validator, required this.hintText, this.currentValue});

  @override
  State<StatefulWidget> createState() {
    return _InternationalIdFormField();
  }

}

class _InternationalIdFormField extends State<InternationalIdFormField>{
  @override
  Widget build(BuildContext context) {
 return TextFormField(
   maxLength: 11,
   validator: widget.validator,
   onChanged: widget.onChanged,
   initialValue: widget.currentValue,
   keyboardType: TextInputType.number,
   decoration: InputDecoration(
     hintText: "الرقم الوطني",


   ),

 );
  }

}