import 'dart:ffi';

import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:flutter/material.dart';




class MyTextFormField extends StatelessWidget {
  final Function ?validator;
  final  void Function() ?ontap;
  final Function ?onchange;
  final String ?hintText;
  Color ?fillColor;
  Color ?textColor;
  Color ?focusedBorderColor;
  Color ?enabledBorderColor;
  TextEditingController ?controller;
  bool ?obsecure;
  Widget ?prefixIcon;
  Widget ?suffixIcon;
  bool ?multiLines;
  TextInputType? KeyboardType;
  String ?fontFamily;

  MyTextFormField({
    key,
     this.validator,
     this.hintText,
     this.KeyboardType,
     this.controller,
    // this.controller,
    this.ontap,
    this.suffixIcon,
    this.onchange,
    this.prefixIcon,
    this.obsecure = false,
    this.multiLines = false,
    this.fillColor =AppColors.myGray,
    this.textColor = AppColors.myBlue,
    this.focusedBorderColor = AppColors.myGray,
    this.enabledBorderColor = AppColors.myGray,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 13.0,left: 13,top: 10),
      child: TextFormField(
        textAlign: TextAlign.right,
        maxLines: multiLines! ? 4 : 1,
        obscureText: obsecure!,
        onTap:ontap,
        controller: controller,
        cursorColor: AppColors.myBlue,
        style: TextStyle(
          color: textColor,
          fontFamily: fontFamily,
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
        keyboardType: KeyboardType!=null?KeyboardType:TextInputType.text,
        validator: (value) => validator!(value),
        onChanged: (value) => onchange!(value) ,
        decoration: InputDecoration(
            prefixIcon: multiLines!
                ? Container(
                height: 80,
                width: 10,
                alignment: Alignment.topCenter,
                child: prefixIcon)
                : prefixIcon,
            suffixIcon: suffixIcon!=null?suffixIcon:null,
            fillColor: fillColor,
            hintText: hintText,
            hintStyle:  TextStyle(
                color: Colors.grey,
                fontSize: 18,
              fontWeight: FontWeight.normal,
               ),
            filled: true,
            border: UnderlineInputBorder(
                borderSide:  BorderSide(color: AppColors.myGray),
                borderRadius: BorderRadius.circular(10)),
            enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: enabledBorderColor!),
                borderRadius: BorderRadius.circular(10)),
            focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: focusedBorderColor!),
                borderRadius: BorderRadius.circular(10)),
            errorBorder: UnderlineInputBorder(
                borderSide: const BorderSide(color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
            focusedErrorBorder: UnderlineInputBorder(
                borderSide: const BorderSide(color: Colors.red),
                borderRadius: BorderRadius.circular(10))
        ),
      ),
    );
  }
}
_onchange(){}
