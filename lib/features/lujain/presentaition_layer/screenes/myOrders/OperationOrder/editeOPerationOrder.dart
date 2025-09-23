import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../constants/icons.dart';

class EditeOperationOrder extends StatelessWidget {
  const EditeOperationOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تعديل طلب")),
        leading: BackArrowIcon(context),
      ),
      body:body() ,
    );
  }
}


Widget body(){
  return Text("");
}