import 'dart:developer';
import 'dart:io';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form.dart';
import 'package:aqar/core/public_manager/image_picker/image_picker_bloc.dart';
import 'package:aqar/core/public_manager/image_picker/image_picker_event.dart';
import 'package:aqar/core/public_manager/image_picker/image_picker_state.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/image_picker_utils.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/register_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/add_user_cubit.dart';
import 'package:aqar/features/profile/presentation/pages/login_screen.dart';
import 'package:aqar/features/profile/presentation/pages/verify_email_after_register_screen.dart';
import 'package:aqar/features/profile/presentation/widgets/asking_if_register.dart';
import 'package:aqar/features/profile/presentation/widgets/register_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _RegisterScreen();
  }
}

class _RegisterScreen extends State<RegisterScreen> {
  final formState = GlobalKey<FormState>();
  final imageBloc = ImagePickerBloc(ImagePickerUtils());
  ImageProvider image = const AssetImage("assets/images/bgc.png");

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          title: Text("إنشاء الحساب"),
        ),
        body: BlocProvider(
          create: (ctx) {
            return AddUserCubit(
                registerUseCase: RegisterUseCase(
                    profileRepository: ProfileRepositoryImpl(
                        profileRemoteDataSource:
                            ProfileRemoteDataSourceWithDio(dio: Dio()),
                        profileLocalDataSource:
                            ProfileLocalDataSourceWithSharedPreferences())));
          },
          child: BlocConsumer<AddUserCubit, AddUserState>(
            listener: (ctx, state) {
              if (state is FailedAddUserState) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.message)));
              }
              if (state is SuccessAddUserState) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.message)));
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => VerfiyEmailAfterRegisterScreen(
                            param: ctx.read<AddUserCubit>().userParam)));
              }
            },
            builder: (context, state) {
              return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width / 10, vertical: height / 10),
                  child: Align(
                      alignment: Alignment.topCenter,
                      child: SingleChildScrollView(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            const Text(AppConstants.location),
                            AddressForm(
                              onAddressChange: (value) {
                                context.read<AddUserCubit>().userParam.setGovId(
                                      value.governorate.id,
                                    );

                                context.read<AddUserCubit>().userParam.setRegId(
                                      value.region.id,
                                    );
                                context
                                    .read<AddUserCubit>()
                                    .userParam
                                    .setTownId(value.town.id);
                              },
                              height: height,
                              listWidth: width,
                              listHeight: height,
                            ),
                            const Text(AppConstants.personalInformation),
                            RegisterForm(
                              formKey: formState,
                              onChanged: (value) {
                                setState(() {
                                  context.read<AddUserCubit>().userParam =
                                      value;
                                });
                              },
                              userParam: context.read<AddUserCubit>().userParam,
                            ),
                            Center(
                                child: TextButton(
                                    style: TextButton.styleFrom(
                                        backgroundColor: AppColors.myGreen),
                                    onPressed: () {
                                      bool isValid =
                                          formState.currentState!.validate();
                                      if (isValid) {
                                        log("password : ${context.read<AddUserCubit>().userParam.password}\n"
                                            "c_password : ${context.read<AddUserCubit>().userParam.confirmPassword}\n"
                                            "email : ${context.read<AddUserCubit>().userParam.email}\n"
                                            "fname : ${context.read<AddUserCubit>().userParam.first_name}\n"
                                            "lname : ${context.read<AddUserCubit>().userParam.last_name}\n"
                                            "father : ${context.read<AddUserCubit>().userParam.father_name}\n"
                                            "date : ${DateFormat('yyyy/MM/dd', "en").format(context.read<AddUserCubit>().userParam.birth_date!).toString()}\n"
                                            "phone : ${context.read<AddUserCubit>().userParam.phone}\n"
                                            "gov : ${context.read<AddUserCubit>().userParam.governorateId}\n"
                                            "town : ${context.read<AddUserCubit>().userParam.townId}\n"
                                            "region : ${context.read<AddUserCubit>().userParam.regionId}\n");
                                        context
                                            .read<AddUserCubit>()
                                            .register(imageBloc.state.file);
                                      }
                                    },
                                    child: state is LoadingAddUserState
                                        ? CircularProgressIndicator()
                                        : Text(AppConstants.createAccount))),
                            // TextButton(
                            //     style: TextButton.styleFrom(
                            //         backgroundColor: AppColors.myBlue),
                            //     onPressed: () {},
                            //     child: Text(AppConstants.loginText)),
                            AskingIfRegister(
                                mainText: "ألديك حساب ؟",
                                buttonText: " تسجيل الدخول",
                                onPressed: () {
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              LoginScreen("")));
                                }),
                          ]))));
            },
          ),
        ));
  }
}
