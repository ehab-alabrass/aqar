
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constants/icons.dart';



class Test extends StatelessWidget {
   Test({key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body:Center(
        child: Container(
            height: 20,
            width: 20,
            child: ServiceNavBarIcon(context)),
      ),
    );
  }
}
