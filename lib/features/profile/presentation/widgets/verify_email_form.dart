import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/resources/fields/otp_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class VerifyEmailForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final ValueChanged<UserParam> onChanged;
  final UserParam param;

  const VerifyEmailForm({
    super.key,
    required this.param,
    required this.formKey,
    required this.onChanged,
  });

  @override
  State<StatefulWidget> createState() => _VerfiyEmailAfterRegister();
}

class _VerfiyEmailAfterRegister extends State<VerifyEmailForm> {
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
        ],
      ),
    );
  }
}
