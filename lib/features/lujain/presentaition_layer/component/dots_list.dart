import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';


class Dots_List extends StatelessWidget {
    final int ?list_length;
    final int ?index_of_greenDot;
   Dots_List({ this.list_length, this.index_of_greenDot});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Container(
          width:MediaQuery.of(context).size.width/4,
          height: 20,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0,right: 8),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index)=>Dot(context,index),
                    separatorBuilder:(context,index)=> SizedBox(width: 5,),
                    itemCount: list_length!,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

   Widget Dot(BuildContext context,int index) {
     if(index_of_greenDot!=index)
     {
       return Padding(
         padding: const EdgeInsets.all(3.0),
         child: CircleAvatar(
           backgroundColor: AppColors.myBlue,
           radius: 4,),
       );
     }else{
       return Padding(
         padding: const EdgeInsets.all(3.0),
         child: CircleAvatar(
           backgroundColor: AppColors.myGreen,
           radius: 6,),
       );
     }
   }


}

