import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/resources/fields/EmailFormField.dart';
import 'package:flutter/cupertino.dart';

class EmailForRessetPasswordForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  final UserParam param;
  final ValueChanged<UserParam> onChanged;

  const EmailForRessetPasswordForm({
    super.key,
    required this.formKey,
    required this.param,
    required this.onChanged,
  });

  @override
  State<StatefulWidget> createState() {
    return _EmailForRessetPasswordForm();
  }
}

class _EmailForRessetPasswordForm extends State<EmailForRessetPasswordForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
        key: widget.formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            EmailFormField(
              validator: widget.param.emailValidator,
              onChanged: (email) =>
                  widget.onChanged(widget.param.copyWith(email: email)),
              currentValue: widget.param.email,
              hintText: AppConstants.emailAddress,
            ),
          ],
        ));
  }
}
