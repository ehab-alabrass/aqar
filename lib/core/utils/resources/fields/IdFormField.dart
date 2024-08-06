import 'package:flutter/material.dart';

class IdFormField extends StatefulWidget{

  final TextDirection textDirection;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final String hintText;
  final String ? currentValue;
  final FocusNode ? nextFocusNode;
  final FocusNode ? focusNode;
  final TextAlign textAlign;
  IdFormField({
    required this.validator,
    required this.onChanged,
    required this.currentValue,
    required this.hintText,
    required this.textDirection,
    this.nextFocusNode,
    this.focusNode,
    required this.textAlign,


  });
  @override
  State<StatefulWidget> createState() {
    return _IdFormField(
    );
  }






}

class _IdFormField extends State<IdFormField>{
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textDirection: widget.textDirection,
      keyboardType: TextInputType.text,
      focusNode: widget.focusNode,
      onFieldSubmitted: (_)=>widget.nextFocusNode,
      textAlign: widget.textAlign,

      initialValue: widget.currentValue,
      validator: widget.validator,
      onChanged: widget.onChanged,
      decoration: InputDecoration(

        hintText: widget.hintText,


      ),

    );
  }







}