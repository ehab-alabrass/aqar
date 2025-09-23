import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';




class Floating_ActionButton extends StatelessWidget {
  Color ?color;
  Icon ?icon;
  void Function() ?OnPressed;
   Floating_ActionButton({
     key,
     this.icon,
     this.color,
      this.OnPressed
   });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        onPressed: OnPressed,
      backgroundColor: color!=null?color:AppColors.myBlue,
      child: icon!=null?icon:Icon(Icons.add,color: Colors.white,),

    );
  }
}
