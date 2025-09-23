import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/resources/fields/DescriptionFormFiled.dart';
import 'package:aqar/core/utils/resources/fields/EmailFormField.dart';
import 'package:aqar/core/utils/resources/fields/NameFormField.dart';
import 'package:aqar/core/utils/resources/fields/PhoneFormField.dart';
import 'package:flutter/cupertino.dart';

class ServiceProviderForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  final ValueChanged<ServiceProviderParam> onChanged;

  final ServiceProviderParam serviceProviderParam;

  const ServiceProviderForm(
      {super.key,
      required this.formKey,
      required this.onChanged,
      required this.serviceProviderParam});

  @override
  State<StatefulWidget> createState() {
    return _ServiceProviderForm();
  }
}

class _ServiceProviderForm extends State<ServiceProviderForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
        key: widget.formKey,
        child: Column(
          children: [
            NameFormField(
              validator: widget.serviceProviderParam.nameValidator,
              onChanged: (name) => widget
                  .onChanged(widget.serviceProviderParam.copyWith(name: name)),
              currentValue: widget.serviceProviderParam.name,
              hintText: AppConstants.name,
            ),
            PhoneFormField(
                validator: widget.serviceProviderParam.phoneValidator,
                onChanged: (phone) => widget.onChanged(
                    widget.serviceProviderParam.copyWith(mobile_number: phone)),
                currentValue: widget.serviceProviderParam.mobile_number,
                hintText: AppConstants.mobileNumber),
            EmailFormField(
                validator: widget.serviceProviderParam.emailValidator,
                onChanged: (email) => widget.onChanged(
                    widget.serviceProviderParam.copyWith(email: email)),
                currentValue: widget.serviceProviderParam.email,
                hintText: AppConstants.emailAddress),
            DescriptionFormField(
              hintText: "",
              onChanged: (description) => widget.onChanged(widget
                  .serviceProviderParam
                  .copyWith(descreption: description)),
              currentValue: widget.serviceProviderParam.descreption,
            )
          ],
        ));
  }
}
