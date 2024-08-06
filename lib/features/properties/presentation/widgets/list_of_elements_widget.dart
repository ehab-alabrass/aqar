import 'dart:developer';

import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:flutter/cupertino.dart';

import 'choose_widget.dart';

class ListOfElementsWidget extends StatelessWidget{



  final Widget widget;

  const ListOfElementsWidget({super.key, required this.widget});

   @override
  Widget build(BuildContext context) {
    return Align(
              alignment: Alignment.centerRight,
              child:widget);

  }



}