import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/resources/fields/EmailFormField.dart';
import 'package:aqar/core/utils/resources/fields/NameFormField.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constatnts/app_constants.dart';
import '../../../../core/utils/resources/fields/PhoneFormField.dart';

class EditUserAccountInformationForm extends StatefulWidget {
  final GlobalKey<FormState> formState;
  final UserParam param;
  final ValueChanged<UserParam> onChanged;

  const EditUserAccountInformationForm(
      {super.key,
      required this.formState,
      required this.param,
      required this.onChanged});

  @override
  State<StatefulWidget> createState() {
    return _EditUserAccountInformationForm();
  }
}

class _EditUserAccountInformationForm
    extends State<EditUserAccountInformationForm> {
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
              child: EmailFormField(
                  validator: widget.param.emailValidator,
                  onChanged: (name) =>
                      widget.onChanged(widget.param.copyWith(email: name)),
                  currentValue: widget.param.email,
                  hintText: AppConstants.emailText),
            ),
          ],
        ));
  }
}
