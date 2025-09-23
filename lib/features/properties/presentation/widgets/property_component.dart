import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PropertyComponent extends StatelessWidget {
  final Datum property;
  final String image;
  final double width;
  final double height;
  final VoidCallback onTop;
  final Widget widget;
  final String price;
  final double borderRadiusValue;

  const PropertyComponent(
      {super.key,
      required this.image,
      required this.width,
      required this.height,
      required this.onTop,
      required this.widget,
      required this.price,
      required this.borderRadiusValue,
      required this.property});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding:
            EdgeInsets.symmetric(vertical: width / 30, horizontal: width / 30),
        child: InkWell(
            onTap: onTop,
            child: Align(
              alignment: Alignment.center,
              child: Stack(children: [
                Container(
                    alignment: Alignment.bottomCenter,
                    width: width / 2.5,
                    height: height + height / 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadiusValue),
                      color: AppColors.myGray2,
                    ),
                    child: Text(
                        "السعر : ${property.price} الموقع : ${property.address[2].value.name}")),
                Container(
                  width: width / 2.5,
                  height: height,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadiusValue),
                      color: AppColors.myGray2,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: image == null
                            ? AssetImage("")
                            : NetworkImage(image),
                      )),
                ),
                widget
              ]),
            )));
  }
}
