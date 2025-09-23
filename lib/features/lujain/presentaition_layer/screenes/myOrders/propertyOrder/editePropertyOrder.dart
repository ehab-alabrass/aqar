import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/config/themes/app_colors.dart';
import '../../../../constants/icons.dart';
import '../../../../responsive_ui/ui_component/info_widget.dart';
import '../../../component/my_text_form_field.dart';
import '../../../component/normalDialog.dart';

class EditePropertyOrder extends StatelessWidget {
  var item;

  EditePropertyOrder({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
            alignment: Alignment.topRight,
            child: Text("تعديل طلب")),
        leading: BackArrowIcon(context),
      ),
      body: body(),
    );
  }
}

final _key = GlobalKey<FormState>();
var _priceController = TextEditingController();
var _areaController = TextEditingController();
var _typeOwnerController = TextEditingController();

Widget body() {
  return InfoWidget(
    builder: (context, deviceTnfo) {
      return Form(
        key: _key,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //price
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20,),
              child: Text("السعر",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 20.sp),
              ),
            ),
            MyTextFormField(
              controller: _priceController,
              KeyboardType: TextInputType.number,
              validator: (value) {
                if (value.isEmpty) {
                  return "املئ الحقل من فضلك ";
                }
                return null;
              },
            ),
            //area
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20,),
              child: Text("المساحة",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 20.sp),
              ),
            ),
            MyTextFormField(
              controller: _areaController,
              KeyboardType: TextInputType.number,
              validator: (value) {
                if (value.isEmpty) {
                  return "املئ الحقل من فضلك ";
                }
                return null;
              },
            ),
            //type owner
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20,),
              child: Text("نوع الملكية",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 20.sp),
              ),
            ),
            MyTextFormField(
              controller: _typeOwnerController,
              KeyboardType: TextInputType.none,
              ontap: () {
                showDialog<bool>(
                  context: context,
                  builder: (context) {
                    return NormalDialog(
                      title: "اختر نوع الملكية",
                      texts: [
                        TextButton(
                          onPressed: () {
                            _typeOwnerController.text = 'طابو اخضر';
                            Navigator.pop(context);
                          },
                          child: Text("طابو اخضر",
                            style: TextStyle(
                              fontSize: 17.0.sp,
                              color: AppColors.myBlue,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            _typeOwnerController.text = 'وضع يد';
                            Navigator.pop(context);
                          },
                          child: Text("وضع يد",
                            style: TextStyle(
                              fontSize: 17.0.sp,
                              color: AppColors.myBlue,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      );
    },
  );
}