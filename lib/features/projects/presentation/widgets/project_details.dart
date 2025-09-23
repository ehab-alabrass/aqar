import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/projects/domain/entities/towers_entity.dart';
import 'package:flutter/cupertino.dart';

class ProjectDetails extends StatelessWidget {
  final double width;

  final double height;

  final Data data;

  const ProjectDetails(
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
                  Text(
                      "${data.address![0].value!.name!} - ${data.address![1].value!.name!} - ${data.address![2].value!.name!}"),
                  Text(data.area!),
                  Text(data.specification![0].type!),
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
                image: NetworkImage(data.photo![0].url!), fit: BoxFit.fill),
          ),
        ),
      ],
    );
  }
}
