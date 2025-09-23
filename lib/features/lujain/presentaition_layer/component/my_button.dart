import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class MyButton extends StatelessWidget {
  final String ?text;
  final VoidCallback ?onPressed;
  final Color ?color;

  MyButton({ this.text,  this.onPressed, this.color});

  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      builder: (context,deviceinfo){
        return Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Container(
              width:deviceinfo.localWidth!*3,
              height:deviceinfo.localHeight,
              child: ElevatedButton(
                onPressed: onPressed,
                child: Text(text!,
                  style: TextStyle(fontSize:deviceinfo.localWidth!/3.5,fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  backgroundColor: color,
                ),
              ),
            ),
          ),
        );
      },

    );
  }
}