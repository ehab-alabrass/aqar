// import 'package:aqar/core/params/user_param.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class VerifyEmailForm extends StatefulWidget {
//   final GlobalKey<FormState> formKey;
//   final ValueChanged<UserParam> onChanged;
//   final UserParam param;
//
//   const VerifyEmailForm({
//     super.key,
//     required this.param,
//     required this.formKey,
//     required this.onChanged,
//   });
//
//   @override
//   State<StatefulWidget> createState() => _VerfiyEmailAfterRegister();
// }
//
// class _VerfiyEmailAfterRegister extends State<VerifyEmailForm> {
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     return Form(
//       key: widget.formKey,
//       child: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(vertical: height / 6),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 OtpElementField(
//                   onChanged: (code) {
//                     widget.onChanged(
//                         widget.verifyViewModel.copyWith(code1: code));
//                     if (code.length == 1) {
//                       FocusScope.of(context).nextFocus();
//                     }
//                   },
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code1,
//                 ),
//                 OtpElementField(
//                   onChanged: (code) {
//                     widget.onChanged(
//                         widget.verifyViewModel.copyWith(code2: code));
//                     if (code.length == 1) {
//                       FocusScope.of(context).nextFocus();
//                     }
//                   },
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code2,
//                 ),
//                 OtpElementField(
//                   onChanged: (code) {
//                     widget.onChanged(
//                         widget.verifyViewModel.copyWith(code3: code));
//                     if (code.length == 1) {
//                       FocusScope.of(context).nextFocus();
//                     }
//                   },
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code3,
//                 ),
//                 OtpElementField(
//                   onChanged: (code) => widget
//                       .onChanged(widget.verifyViewModel.copyWith(code4: code)),
//                   validator: widget.verifyViewModel.codeValidator,
//                   currentValue: widget.verifyViewModel.code4,
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: 20,
//           ),
//         ],
//       ),
//     );
//   }
// }
