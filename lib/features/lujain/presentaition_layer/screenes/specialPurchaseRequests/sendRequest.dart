import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:aqar/core/utils/resources/fields/PhoneFormField.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/specialPurchaseRequests/states.dart';
import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/constants/icons.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/my_button.dart';
import 'package:aqar/features/lujain/presentaition_layer/component/my_text_form_field.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Bussnies_logic_layer/specialPurchaseRequests/cubit.dart';

class SendRequest extends StatelessWidget {
  var model;

  SendRequest({this.model, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
            alignment: Alignment.topRight, child: Text("ارسال طلب ")),
        leading: BackArrowIcon(context),
      ),
      body: body(model),
    );
  }
}

var sendcontroller = TextEditingController();
var descriptioncontroller = TextEditingController();

Widget body(model) {
  sendcontroller.clear();
  descriptioncontroller.clear();
  return InfoWidget(builder: (context, deviceInfo) {
    return BlocProvider(
      create: (BuildContext context) => SpecialPurchaseRequestsCubit(),
      child: BlocConsumer<SpecialPurchaseRequestsCubit,
          SpecialPurchaseRequestsState>(
        listener: (context, state) {
          if (state is SuccessSendRequestState) {
            if (state.sendRequestModel.status == true) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.sendRequestModel.msg),
                  duration: Duration(seconds: 3),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.sendRequestModel.msg),
                  duration: Duration(seconds: 3),
                  backgroundColor: Colors.red,
                ),
              );
              Navigator.of(context).pop();
            }
          }
        },
        builder: (context, state) {
          var cubit = SpecialPurchaseRequestsCubit.get(context);
          return Column(
            children: [
              SizedBox(
                height: deviceInfo.screenHeight! / 12.h,
              ),
              PhoneFormField(
                  validator: (phone) {
                    if (phone!.isEmpty) {
                      return "يجب ملئ الحقل";
                    }

                    if (!(phone.startsWith('093') ||
                        phone.startsWith('094') ||
                        phone.startsWith('095') ||
                        phone.startsWith('096') ||
                        phone.startsWith('098') ||
                        phone.startsWith('099'))) {
                      return "رقم غير صالح";
                    }

                    if (phone.isValidPhoneLingth()) {
                      return "رقم غير صالح";
                    }

                    return null;
                  },
                  controller: sendcontroller,
                  onChanged: (value) {},
                  currentValue: null,
                  hintText: "رقم هاتفك"),
              SizedBox(
                height: deviceInfo.screenHeight! / 12.h,
              ),
              MyTextFormField(
                hintText: "وصف عن طلبك (اختياري)",
                KeyboardType: TextInputType.multiline,
                controller: descriptioncontroller,
              ),
              SizedBox(
                height: deviceInfo.screenHeight! / 12.h,
              ),
              SizedBox(
                width: deviceInfo.screenWidth! / 2.w,
                height: deviceInfo.screenHeight! / 12.h,
                child: (cubit.state is LoadSendRequestState)
                    ? CircularProgressIndicator(
                        color: AppColors.myGreen,
                      )
                    : MyButton(
                        color: AppColors.myBlue,
                        onPressed: () {
                          cubit.sendRequests(
                            property_id: model.id,
                            typePublication_id: model.typePublication.id,
                            serialNumber: model.serialNumber,
                            mobile: sendcontroller.text,
                            description: descriptioncontroller.text,
                          );
                        },
                        text: "ارسال طلب",
                      ),
              ),
            ],
          );
        },
      ),
    );
  });
}
