import 'dart:developer';

import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/add_user_cubit.dart';
import 'package:aqar/features/profile/presentation/widgets/register_form.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _RegisterScreen();
  }
  
}

class _RegisterScreen extends State<RegisterScreen>{
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
   return Scaffold(
       appBar: AppBar(

       ),
       body: BlocProvider(
         create: (context){
           return AddUserCubit();
         },

         child: BlocBuilder<AddUserCubit,AddUserState>(
           builder: (context,state){
             return Padding(
                 padding:
                 EdgeInsets.symmetric(horizontal: width / 10, vertical: height / 10),
                 child: Align(
                     alignment: Alignment.topCenter,
                     child: SingleChildScrollView(
                         child: Column(
                             children: [
                               AddressForm(

                                 height: height, listWidth: width, listHeight: height,
                                 param: context.read<AddUserCubit>(),),
                               RegisterForm(formKey: formState,
                                 onChanged: ( value) {
                                 context.read<AddUserCubit>().userParam = value;
                                 log(context.read<AddUserCubit>().userParam.first_name!);
                                 },
                                 userParam:  context.read<AddUserCubit>().userParam ,)
                             ]
                         ))));
           },
         ),
       )


   );
  }
  
}