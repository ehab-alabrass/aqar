import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/resend_verify_code_use_case.dart';
import 'package:aqar/features/profile/domain/usecases/verfiy_email_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/re_send_code/re_send_code_cubit.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/verify_email_cubit.dart';
import 'package:aqar/features/profile/presentation/widgets/verify_email_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../lujain/presentaition_layer/screenes/home.dart';

class VerfiyEmailAfterRegisterScreen extends StatefulWidget {
  final UserParam param;

  VerfiyEmailAfterRegisterScreen({super.key, required this.param});

  @override
  State<StatefulWidget> createState() {
    return _VerfiyEmailAfterRegisterScreen();
  }
}

class _VerfiyEmailAfterRegisterScreen
    extends State<VerfiyEmailAfterRegisterScreen> {
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        body: Padding(
      padding: EdgeInsets.symmetric(vertical: height / 25),
      child: BlocProvider(
        create: (ctx) {
          return VerifyEmailCubit(
              verfiyEmailUseCase: VerfiyEmailUseCase(
                  profileRepository: ProfileRepositoryImpl(
                      profileRemoteDataSource:
                          ProfileRemoteDataSourceWithDio(dio: Dio()),
                      profileLocalDataSource:
                          ProfileLocalDataSourceWithSharedPreferences())),
              param: widget.param);
        },
        child: BlocConsumer<VerifyEmailCubit, VerifyEmailState>(
          listener: (context, state) {
            if (state is VerifyEmailSuccess) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const Home()),
                  (Route<dynamic> route) => false);
            }
            if (state is VerifyEmailFailed) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'يرجى إدخال رمز التأكيد اللذي تلقيته على الإيميل أو الرقم',
                  style: TextStyle(
                      color: AppColors.myBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: height / 50),
                ),
                VerifyEmailForm(
                    param: context.read<VerifyEmailCubit>().param,
                    formKey: formKey,
                    onChanged: (value) {
                      setState(() {
                        context.read<VerifyEmailCubit>().param = value;
                      });
                    }),
                BlocProvider(
                  create: (ctx) {
                    return ReSendCodeCubit(
                        resendVerifyCodeUseCase: ResendVerifyCodeUseCase(
                            profileRepository: ProfileRepositoryImpl(
                                profileRemoteDataSource:
                                    ProfileRemoteDataSourceWithDio(dio: Dio()),
                                profileLocalDataSource:
                                    ProfileLocalDataSourceWithSharedPreferences())),
                        param: widget.param);
                  },
                  child: BlocConsumer<ReSendCodeCubit, ReSendCodeState>(
                    listener: (context, state) {
                      if (state is ReSendCodeSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)));
                      }
                      if (state is ReSendCodeFailed) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      return TextButton(
                        onPressed: () async {
                          context.read<ReSendCodeCubit>().reSend();
                        },
                        style: TextButton.styleFrom(
                            backgroundColor: AppColors.myGreen),
                        child: (state is ReSendCodeLoading)
                            ? CircularProgressIndicator()
                            : Text(
                                "إعادة إرسال الرمز",
                                style: TextStyle(color: Colors.white),
                              ),
                      );
                    },
                  ),
                ),
                TextButton(
                  style:
                      TextButton.styleFrom(backgroundColor: AppColors.myBlue),
                  onPressed: () {
                    var isValid = formKey.currentState!.validate();
                    if (isValid) {
                      log("${context.read<VerifyEmailCubit>()..param.email}\n"
                          "${context.read<VerifyEmailCubit>()..param.code1}\n"
                          "${context.read<VerifyEmailCubit>()..param.code2}\n"
                          "${context.read<VerifyEmailCubit>()..param.code3}\n"
                          "${context.read<VerifyEmailCubit>()..param.code4}\n");
                      context.read<VerifyEmailCubit>().verifyEmail();
                    }
                  },
                  child: (state is VerifyEmailLoading)
                      ? const CircularProgressIndicator()
                      : const Text(
                          'تم',
                          style: TextStyle(color: Colors.white),
                        ),
                )
              ],
            );
          },
        ),
      ),
    ));
  }
}
