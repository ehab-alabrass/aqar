import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';

import 'app_colors.dart';

class MyTextAlign {
  static const TextAlign myTextAlign = TextAlign.end;

}

class MyTextDirction{
  static const TextDirection myTextDirection = TextDirection.ltr;


}
class InputTheme {
  OutlineInputBorder _buildOutLineBorder(Color color){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(
            color: color,
            width: 1
        )

    );

  }

  UnderlineInputBorder _buildUnderlineInputBorder(Color color){
    return UnderlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color,width: 0),
    );
  }
  TextStyle _textStyle(){
    return TextStyle(
        fontSize: 10
    );
  }


  InputDecorationTheme theme()=>InputDecorationTheme(
      border: _buildOutLineBorder(Colors.transparent),
      focusedBorder: _buildOutLineBorder(Colors.transparent),
      enabledBorder: _buildOutLineBorder(Colors.transparent),
      errorBorder: _buildOutLineBorder(Colors.red),
      focusedErrorBorder: _buildOutLineBorder(Colors.red),
      fillColor: AppColors.myGray2,
      filled: true

  );

}