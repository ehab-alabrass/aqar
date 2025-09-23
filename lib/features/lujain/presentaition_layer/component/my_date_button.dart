import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';


class MYDateButton extends StatelessWidget {
  final String ?text;
  final VoidCallback ?onPressed;
   MYDateButton({ this.onPressed, this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Container(
          width:MediaQuery.of(context).size.width/1.2,
          height:MediaQuery.of(context).size.height/14 ,
          child: ElevatedButton(
            onPressed: onPressed,
            child: Text(text!,
              style: TextStyle(fontSize:19,fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              // primary: AppColors.myGray,
              backgroundColor:AppColors.myGray,
            ),
          ),
        ),
      ),
    );
  }
}
