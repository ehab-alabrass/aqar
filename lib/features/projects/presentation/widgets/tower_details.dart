import 'package:aqar/core/config/themes/app_colors.dart';

import 'package:flutter/cupertino.dart';

import '../../domain/entities/floor_entity.dart';

class TowerDetails extends StatelessWidget {
  final double width;

  final double height;

  final Data data;

  const TowerDetails(
      {super.key,
      required this.width,
      required this.height,
      required this.data});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            alignment: Alignment.bottomRight,
            width: width,
            height: height,
            color: AppColors.myGray2,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width / 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.name!),

                  Text(data.area!),

                  //Text(data.description!),
                ],
              ),
            )),
        Container(
          width: width,
          height: height / 2,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(spreadRadius: 0.8),
            ],
            image: DecorationImage(
                image: NetworkImage(data.photos![0].url!), fit: BoxFit.fill),
          ),
        ),
      ],
    );
  }
}
