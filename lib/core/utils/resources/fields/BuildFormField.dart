import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildFormField extends StatefulWidget{
  final Widget ? sufIcon;
  final bool obText ;
  BuildFormField({

    this.sufIcon,
   required this.obText
});

  @override
  State<StatefulWidget> createState() =>_BuildFormField();




}


class _BuildFormField extends State<BuildFormField>{
  @override
  Widget build(BuildContext context) {
  return TextFormField(
    obscureText: widget.obText,
    decoration: InputDecoration(
      suffixIcon: widget.sufIcon,

    ),





  );
  }





}