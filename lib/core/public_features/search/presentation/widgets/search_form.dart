import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/public_features/search/presentation/widgets/price_field.dart';
import 'package:aqar/core/public_features/search/presentation/widgets/room_field.dart';
import 'package:aqar/core/public_features/search/presentation/widgets/space_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchForm extends StatefulWidget {
  final GlobalKey<FormState> formState;
  final SearchParam param;
  final ValueChanged<SearchParam> onChanged;
  final double width;

  const SearchForm(
      {super.key,
      required this.formState,
      required this.param,
      required this.onChanged,
      required this.width});

  @override
  State<StatefulWidget> createState() {
    return _SearchForm();
  }
}

class _SearchForm extends State<SearchForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("السعر"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("من"),
            Container(
              width: widget.width * 1.5,
              child: PriceField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(minPrice: value)),
                  currentValue: widget.param.minPrice),
            ),
            Text("إالى"),
            Container(
              width: widget.width * 1.5,
              child: PriceField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(maxPrice: value)),
                  currentValue: widget.param.maxPrice),
            ),
          ],
        ),
        Divider(),
        Text("المساحة"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("من"),
            Container(
              width: widget.width * 1.5,
              child: SpaceField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(minArea: value)),
                  currentValue: widget.param.minArea),
            ),
            Divider(),
            Text("إلى"),
            Container(
              width: widget.width * 1.5,
              child: SpaceField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(maxArea: value)),
                  currentValue: widget.param.maxArea),
            ),
          ],
        ),
        Divider(),
        Text("عدد الغرف"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("من"),
            Container(
              width: widget.width * 1.5,
              child: RoomField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(minRoom: value)),
                  currentValue: widget.param.minRoom),
            ),
            Text("إلى"),
            Container(
              width: widget.width * 1.5,
              child: RoomField(
                  onChanged: (value) =>
                      widget.onChanged(widget.param.copyWith(maxRoom: value)),
                  currentValue: widget.param.maxRoom),
            ),
          ],
        ),
      ],
    ));
  }
}
