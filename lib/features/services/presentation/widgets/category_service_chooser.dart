import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryServiceChoose extends StatefulWidget {
  final double height;

  final bool status;
  final VoidCallback onPressed;
  final String name;

  const CategoryServiceChoose(
      {super.key,
      required this.height,
      required this.status,
      required this.onPressed,
      required this.name});

  @override
  State<StatefulWidget> createState() {
    return _CategoryServiceChoose();
  }
}

class _CategoryServiceChoose extends State<CategoryServiceChoose> {
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(vertical: widget.height / 15),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.myGray2,
          ),
          child: Row(
            children: [
              Expanded(child: Center(child: Text(widget.name))),
              IconButton(
                  onPressed: widget.onPressed,
                  icon: widget.status
                      ? Icon(Icons.arrow_upward_outlined)
                      : Icon(Icons.arrow_downward_outlined)),
            ],
          ),
        ));
  }
}
