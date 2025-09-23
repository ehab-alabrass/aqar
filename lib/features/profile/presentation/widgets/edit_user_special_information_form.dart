import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/resources/fields/NameFormField.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constatnts/app_constants.dart';
import '../../../../core/utils/resources/fields/PhoneFormField.dart';

class EditUserSpecialInformationForm extends StatefulWidget {
  final GlobalKey<FormState> formState;
  final UserParam param;
  final ValueChanged<UserParam> onChanged;

  const EditUserSpecialInformationForm(
      {super.key,
      required this.formState,
      required this.param,
      required this.onChanged});

  @override
  State<StatefulWidget> createState() {
    return _EditUserSpecialInformationForm();
  }
}

class _EditUserSpecialInformationForm
    extends State<EditUserSpecialInformationForm> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Form(
        key: widget.formState,
        child: Column(
          children: [
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 0.0, vertical: height / 50),
              child: NameFormField(
                  validator: widget.param.nameValidator,
                  onChanged: (name) =>
                      widget.onChanged(widget.param.copyWith(first_name: name)),
                  currentValue: widget.param.first_name,
                  hintText: AppConstants.name),
            ),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 0.0, vertical: height / 50),
              child: NameFormField(
                  validator: widget.param.nameValidator,
                  onChanged: (name) => widget
                      .onChanged(widget.param.copyWith(father_name: name)),
                  currentValue: widget.param.father_name,
                  hintText: AppConstants.fatherName),
            ),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 0.0, vertical: height / 50),
              child: NameFormField(
                  validator: widget.param.nameValidator,
                  onChanged: (name) =>
                      widget.onChanged(widget.param.copyWith(last_name: name)),
                  currentValue: widget.param.last_name,
                  hintText: AppConstants.lastName),
            ),
            Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 0.0, vertical: height / 50),
                child: PhoneFormField(
                    validator: widget.param.phoneValidator,
                    onChanged: (phone) =>
                        widget.onChanged(widget.param.copyWith(phone: phone)),
                    currentValue: widget.param.phone,
                    hintText: "phone")),
          ],
        ));
  }
}
