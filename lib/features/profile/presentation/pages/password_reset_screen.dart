//
// import 'package:aqar_service/Data/Models/VerfiyViewModel.dart';
// import 'package:aqar_service/Presentation/Widgets/Auth/PasswordResetForm.dart';
// import 'package:aqar_service/constants/NetworkUrls.dart';
//
// import 'package:aqar_service/constants/colors.dart';
// import 'package:aqar_service/Data/Models/RegisterPersonViewModel.dart';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../../Data/Api_Web_Services/Auth/ResendVerifyCodeAuth.dart';
// import '../../../Data/Api_Web_Services/Auth/SendVerficationCodeToResetPasswordAuth.dart';
// import '../../../Data/Models/AccountViewModel.dart';
// import '../../Widgets/my_button.dart';
//
// class PasswordResestScreen extends StatefulWidget{
//
//   final String email;
//   PasswordResestScreen({
//     super.key, required this.email,
//
//   });
//   @override
//   State<StatefulWidget> createState()=>_PasswordResestScreen();
//
//
// }
//
// class _PasswordResestScreen extends State<PasswordResestScreen >{
//
//   final formState = GlobalKey<FormState>();
//   var accountViewModel = AccountViewModel.newAccount();
//   var verifyCode = VerifyViewModel.newCode();
//   final ResendVerifyCodeAuth resendCode = ResendVerifyCodeAuth();
//   SendVerficationCodeToResetPasswordAuth sendVerficationCodeToResetPasswordAuth = SendVerficationCodeToResetPasswordAuth();
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(child:Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           PassowrdResetForm(
//             formKey: formState,
//             onChanged: (value){
//               setState(() {
//                 verifyCode = value;
//               });
//             }, onChanged2: ( value) {
//             setState(() {
//               accountViewModel = value;
//             });
//           },
//             verifyViewModel: verifyCode,
//             accountViewModel: accountViewModel,),
//           MyButton(
//               text: "إعادة إرسال الرمز",
//               onPressed: ()async{
//                 resendCode.resendCode(widget.email);
//
//               },
//               color: AppColors.myGreen,
//               textColor: Colors.white),
//           MyButton(
//               text: "تأكيد",
//               onPressed: ()async{
//                 final isValid = formState.currentState!.validate();
//
//
//                 assert( isValid==accountViewModel.isValidReset());
//
//
//
//                 if(accountViewModel.isValidReset()){
//                   var response = await sendVerficationCodeToResetPasswordAuth.sendVerficationCodeToResetPassword(
//                       '${verifyCode.code1}${verifyCode.code2}${verifyCode.code3}${verifyCode.code4}',
//                       widget.email,
//                       accountViewModel.password.toString(),
//                       accountViewModel.confirmPassword.toString()
//                   );
//                 }
//
//
//               },
//               color: AppColors.myBlue,
//               textColor: Colors.white)
//         ],
//       )),
//     );
//   }
//
// }
