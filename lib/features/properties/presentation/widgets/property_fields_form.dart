import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/utils/resources/fields/DescriptionFormFiled.dart';
import 'package:aqar/core/utils/resources/fields/price_form_field.dart';
import 'package:aqar/core/utils/resources/fields/space_form_field.dart';
import 'package:flutter/cupertino.dart';

class PropertyFieldsForm extends StatefulWidget {
  final GlobalKey<FormState> formState;
  final ValueChanged<PropertyParam> onChanged;
  final PropertyParam param;
  final double width;
  final double height;

  const PropertyFieldsForm(
      {super.key,
      required this.formState,
      required this.onChanged,
      required this.param,
      required this.width,
      required this.height});

  @override
  State<StatefulWidget> createState() {
    return _PropertyFieldsForm();
  }
}

class _PropertyFieldsForm extends State<PropertyFieldsForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
        key: widget.formState,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(widget.width / 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('السعر/ألف'),
                  Container(
                    width: widget.width / 3,
                    child: PriceFormField(
                        validator: widget.param.priceValidator,
                        onChanged: (value) => widget.onChanged(
                              widget.param.copyWith(price: value),
                            ),
                        currentValue: widget.param.price),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(widget.width / 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('المساحة/م*'),
                  Container(
                    width: widget.width / 3,
                    child: SpaceFormField(
                        validator: widget.param.spaceValidator,
                        onChanged: (value) => widget
                            .onChanged(widget.param.copyWith(area: value)),
                        currentValue: widget.param.area),
                  ),
                ],
              ),
            ),
            Padding(
                padding: EdgeInsets.all(widget.width / 30),
                child: DescriptionFormField(
                    currentValue: widget.param.description,
                    onChanged: (value) => widget
                        .onChanged(widget.param.copyWith(description: value)),
                    hintText: "")),
          ],
        ));
  }
}
