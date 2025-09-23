//
// import 'package:aqar_service/Data/Models/AccountViewModel.dart';
// import 'package:aqar_service/constants/AppTheme.dart';
// import 'package:aqar_service/constants/appConfig.dart';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../../Data/Models/VerfiyViewModel.dart';
// import '../OtpElementField.dart';
// import 'FormFields/PasswordFormField.dart';
//
// class VerfiyEmailAfterRegister extends StatefulWidget{
//   final GlobalKey<FormState> formKey;
//   final ValueChanged<VerifyViewModel> onChanged;
//   final VerifyViewModel verifyViewModel;
//
//
//   const VerfiyEmailAfterRegister({
//     super.key,
//
//     required this.verifyViewModel,
//     required this.formKey,
//     required this.onChanged,
//
//   });
//   @override
//   State<StatefulWidget> createState() =>_VerfiyEmailAfterRegister();
//
//
// }
//
// class _VerfiyEmailAfterRegister extends State<VerfiyEmailAfterRegister>{
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     return Form(
//       key: widget.formKey,
//       child: Column(
//
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(vertical: height/6),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 OtpElementField(
//                   onChanged: (code){
//                     widget.onChanged(widget.verifyViewModel.copyWith(code1: code));
//                     if(code.length==1){
//                       FocusScope.of(context).nextFocus();
//                     }
//
//
//                   },
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code1,
//                 ),
//                 OtpElementField(
//                   onChanged: (code){widget.onChanged(widget.verifyViewModel.copyWith(code2: code));
//                   if(code.length==1){
//                     FocusScope.of(context).nextFocus();
//                   }},
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code2,
//                 ),
//                 OtpElementField(
//                   onChanged: (code){widget.onChanged(widget.verifyViewModel.copyWith(code3: code));
//                   if(code.length==1){
//                     FocusScope.of(context).nextFocus();
//                   }},
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code3,
//                 ),
//                 OtpElementField(
//                   onChanged: (code)=>widget.onChanged(widget.verifyViewModel.copyWith(code4: code)),
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code4,
//                 ),
//
//
//               ],
//             ),
//
//           ),
//
//
//           SizedBox(height: 20,),
//
//         ],
//       ),
//     );
//   }
//
// }
