import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/core/utils/resources/fields/DescriptionFormFiled.dart';
import 'package:aqar/core/utils/resources/fields/PhoneFormField.dart';
import 'package:flutter/cupertino.dart';

class SendRequestForm extends StatefulWidget {
  final GlobalKey<FormState> formState;
  final RequestParam param;
  final ValueChanged<RequestParam> onChanged;

  const SendRequestForm(
      {super.key,
      required this.formState,
      required this.param,
      required this.onChanged});

  @override
  State<StatefulWidget> createState() {
    return _SendRequestForm();
  }
}

class _SendRequestForm extends State<SendRequestForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
        key: widget.formState,
        child: Column(
          children: [
            PhoneFormField(
                validator: widget.param.phoneValidator,
                onChanged: (value) =>
                    widget.onChanged(widget.param.copyWith(phone: value)),
                currentValue: widget.param.phone,
                hintText: "رقم الموبايل"),
            SizedBox(
              height: 10,
            ),
            DescriptionFormField(
                currentValue: widget.param.description,
                onChanged: (value) =>
                    widget.onChanged(widget.param.copyWith(description: value)),
                hintText: "ملاحظات")
          ],
        ));
  }
}
