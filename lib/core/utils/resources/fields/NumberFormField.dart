import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EnterNumber extends StatefulWidget{
  final String text;
  final ValueChanged<String> onChanged;
  final String currentValue;
  final double width;
  final double height;



  const EnterNumber({super.key, required this.text, required this.onChanged, required this.currentValue, required this.width, required this.height});
  @override
  State<StatefulWidget> createState() {
   return _EnterNumber();
  }


}
class _EnterNumber extends State<EnterNumber>{
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(vertical: widget.height/60 ),
        child:Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [

        Container(
          width: widget.width/2,
    child:TextFormField(
      keyboardType: TextInputType.number,
          validator: (value){
            if(value!.isEmpty) {
              return "يجب ملئ الحقل";
            }
          },
          onChanged: widget.onChanged,
          initialValue: widget.currentValue,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            hintText: widget.text
          )),

        ),
        Text(widget.text)
      ],
    ));
  }

}