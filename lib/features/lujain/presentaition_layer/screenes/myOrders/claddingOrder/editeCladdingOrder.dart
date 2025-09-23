import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../constants/icons.dart';

class EditeCladdingOrder extends StatelessWidget {
  const EditeCladdingOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تعديل طلب الاكساء")),
        leading: BackArrowIcon(context),
      ),
      body:body() ,
    );
  }
}


Widget body(){
  return Text("");
}