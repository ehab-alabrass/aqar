import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../constants/icons.dart';

class EditePractitionerOrders extends StatelessWidget {
  const EditePractitionerOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تعديل مقدم خدمة")),
        leading: BackArrowIcon(context),
      ),
      body:body() ,
    );
  }
}


Widget body(){
  return Text("");
}