import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/resources/fields/PasswordFormField.dart';
import 'package:aqar/core/utils/resources/fields/otp_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PassowrdResetForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final ValueChanged<UserParam> onChanged;

  final UserParam param;

  const PassowrdResetForm({
    super.key,
    required this.formKey,
    required this.onChanged,
    required this.param,
  });

  @override
  State<StatefulWidget> createState() => _PassowrdResetForm();
}

class _PassowrdResetForm extends State<PassowrdResetForm> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: height / 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OtpElementField(
                  onChanged: (code) {
                    widget.onChanged(widget.param.copyWith(code1: code));
                    if (code.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  validator: widget.param.codeValidator,
                  currentValue: widget.param.code1,
                ),
                OtpElementField(
                  onChanged: (code) {
                    widget.onChanged(widget.param.copyWith(code2: code));
                    if (code.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  validator: widget.param.codeValidator,
                  currentValue: widget.param.code2,
                ),
                OtpElementField(
                  onChanged: (code) {
                    widget.onChanged(widget.param.copyWith(code3: code));
                    if (code.length == 1) {
                      FocusScope.of(context).nextFocus();
                    }
                  },
                  validator: widget.param.codeValidator,
                  currentValue: widget.param.code3,
                ),
                OtpElementField(
                  onChanged: (code) =>
                      widget.onChanged(widget.param.copyWith(code4: code)),
                  validator: widget.param.codeValidator,
                  currentValue: widget.param.code4,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          PasswordFormField(
            validator: widget.param.passwordValidator,
            onChanged: (password) =>
                widget.onChanged(widget.param.copyWith(password: password)),
            currentValue: widget.param.password,
            hintText: AppConstants.passwordText,
          ),
          PasswordFormField(
            validator: widget.param.confirmPasswordValidator,
            onChanged: (password) => widget
                .onChanged(widget.param.copyWith(confirmPassword: password)),
            currentValue: widget.param.confirmPassword,
            hintText: AppConstants.confirmPasswordText,
          )
        ],
      ),
    );
  }
}
