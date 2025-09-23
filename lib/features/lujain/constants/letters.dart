import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final Text AppName = Text(
  "AQAR&SERVICE",
  style: TextStyle(color: AppColors.myGreen),
);

final Text createAccountMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "انت لا تملك حساب بعد يرجى من حضرتك انشاء حساب أ ولا أو تسجل الدخول في حال أنشأت حساب مسبقا لتستفيد من خدماتنا",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text logoutMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متاكد من تسجيل خروجك ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text deleteAccountMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من حذف الحساب اذا قمت بحذف حسابك ستذهب كامل بياناتك",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text turnoffOrderMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تعطيل  ا خدمتك اذا قمت بتعطيلها لن تظهر بالتطبيق حتى تفعلها مجددا",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text turnOnOrderMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تفعيل طلبك",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text deleteOrderMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من حذف طلبك  ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text editeOrderMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "لايمكنك تعديل طلب تعديل ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text deleteServiceMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من حذف  خدمتك ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text turnoffServiceMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تعطيل  خدمتك ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text turnOnServiceMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تفعيل  خدمتك ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text deletePropertyMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من حذف العقار الخاص بك  ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text enablePropertyMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تفعيل العقار الخاص بك  ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

final Text disablePropertyMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من تعطيل العقار الخاص بك  ",
  textDirection: TextDirection.rtl,
  style: TextStyle(color: AppColors.myBlue, fontWeight: FontWeight.bold),
);

// Notifications

final Text noNotificationMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "انت لا تملك اي اشعارات بعد ",
  textDirection: TextDirection.rtl,
  style: TextStyle(
      color: AppColors.myBlue, fontWeight: FontWeight.bold, fontSize: 20.sp),
);
final Text deleteAllNotificationMessage = Text(
  "مرحبا بك في ${AppName.data}\n"
  "هل انت متأكد من انك تريد حذف الاشعارات اذا قمت بحذف جميع الاشعارات لم تستطيع الوصول لهم مجددا ولكن ستخفف من المساحة التي يأخذونها في التطبيق ",
  textDirection: TextDirection.rtl,
  style: TextStyle(
      color: AppColors.myBlue, fontWeight: FontWeight.bold, fontSize: 20.sp),
);
