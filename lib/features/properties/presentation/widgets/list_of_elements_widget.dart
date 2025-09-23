import 'package:flutter/cupertino.dart';

class ListOfElementsWidget extends StatelessWidget {
  final Widget widget;

  const ListOfElementsWidget({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Align(alignment: Alignment.centerRight, child: widget);
  }
}
