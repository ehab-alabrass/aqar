import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/resources/fields/EmailFormField.dart';
import 'package:aqar/core/utils/resources/fields/PasswordFormField.dart';

import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  final ValueChanged<UserParam> onChanged;

  final UserParam param;

  const LoginForm(
      {super.key,
      required this.formKey,
      required this.param,
      required this.onChanged});

  @override
  State<StatefulWidget> createState() {
    return _LoginForm();
  }
}

class _LoginForm extends State<LoginForm> {
  final emailFocuse = FocusNode();
  final passwordFocuse = FocusNode();

  @override
  void disposed() {
    emailFocuse.dispose();
    passwordFocuse.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          EmailFormField(
            focusNode: emailFocuse,
            nextFocusNode: passwordFocuse,
            validator: widget.param.emailValidator,
            onChanged: (s) => widget.onChanged(widget.param.copyWith(email: s)),
            currentValue: widget.param.email,
            hintText: AppConstants.emailText,
          ),
          PasswordFormField(
              focusNode: passwordFocuse,
              validator: widget.param.passwordValidator,
              onChanged: (password) =>
                  widget.onChanged(widget.param.copyWith(password: password)),
              currentValue: widget.param.password,
              hintText: AppConstants.passwordText),
        ],
      ),
    );
  }
}
