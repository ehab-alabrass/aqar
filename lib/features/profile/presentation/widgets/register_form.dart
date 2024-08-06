import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/resources/fields/NameFormField.dart';
import 'package:aqar/core/utils/resources/fields/PhoneFormField.dart';
import 'package:flutter/cupertino.dart';

class RegisterForm extends StatefulWidget{
  final GlobalKey<FormState> formKey ;
  final ValueChanged<UserParam> onChanged;
  final UserParam userParam;

  const RegisterForm({super.key, required this.formKey, required this.onChanged, required this.userParam});

  @override
  State<StatefulWidget> createState() {
    return _RegisterForm();
  }

}

class _RegisterForm extends State<RegisterForm>{
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Form(
        key: widget.formKey,
        child: Column(children: [
        Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.0,vertical: height/50),
      child:NameFormField(
          validator: widget.userParam.nameValidator,
          onChanged: (name)=>widget.onChanged(widget.userParam.copyWith(first_name: name)),
          currentValue: widget.userParam.first_name,
          hintText: AppConstants.name),





        ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0,vertical: height/50),
            child:NameFormField(
                validator: widget.userParam.nameValidator,
                onChanged: (name)=>widget.onChanged(widget.userParam.copyWith(father_name: name)),
                currentValue: widget.userParam.father_name,
                hintText: AppConstants.fatherName),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0,vertical: height/50),
            child:NameFormField(
                validator: widget.userParam.nameValidator,
                onChanged: (name)=>widget.onChanged(widget.userParam.copyWith(last_name: name)),
                currentValue: widget.userParam.last_name,
                hintText: AppConstants.lastName),
          ),
    Padding(
    padding: EdgeInsets.symmetric(horizontal: 0.0,vertical: height/50),
    child: PhoneFormField(
              validator: widget.userParam.phoneValidator,
              onChanged: (phone)=>widget.onChanged(widget.userParam.copyWith(phone: phone)),
              currentValue: widget.userParam.phone,
              hintText: "phone")),
        ],));
  }

}