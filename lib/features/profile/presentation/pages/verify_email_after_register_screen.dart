// import 'package:aqar/core/config/themes/app_colors.dart';
// import 'package:aqar/core/params/user_param.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class VerfiyEmailAfterRegisterScreen extends StatefulWidget {
//   final UserParam param;
//
//   const VerfiyEmailAfterRegisterScreen({super.key, required this.param});
//
//   @override
//   State<StatefulWidget> createState() {
//     return _VerfiyEmailAfterRegisterScreen();
//   }
// }
//
// class _VerfiyEmailAfterRegisterScreen
//     extends State<VerfiyEmailAfterRegisterScreen> {
//   var formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//         body: Padding(
//       padding: EdgeInsets.symmetric(vertical: height / 25),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             'يرجى إدخال رمز التأكيد اللذي تلقيته على الإيميل أو الرقم',
//             style: TextStyle(
//                 color: AppColors.myBlue,
//                 fontWeight: FontWeight.bold,
//                 fontSize: height / 50),
//           ),
//           VerfiyEmailAfterRegister(
//               verifyViewModel: verfiyViewModel,
//               formKey: formKey,
//               onChanged: (value) {
//                 setState(() {
//                   verfiyViewModel = value;
//                 });
//               }),
//           MyButton(
//               text: "إعادة إرسال الرمز",
//               onPressed: () async {
//                 resendCode.resendCode(widget.email);
//               },
//               color: AppColors.myGreen,
//               textColor: Colors.white),
//           MyButton(
//               text: 'تم',
//               onPressed: () {
//                 var isValid = formKey.currentState!.validate();
//                 if (isValid) {
//                   verify.postVerifyEmail(
//                       widget.email,
//                       '${verfiyViewModel.code1}'
//                       '${verfiyViewModel.code2}'
//                       '${verfiyViewModel.code3}'
//                       '${verfiyViewModel.code4}',
//                       context);
//                 }
//               },
//               color: AppColors.myBlue,
//               textColor: Colors.white)
//         ],
//       ),
//     ));
//   }
// }
