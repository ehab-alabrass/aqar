import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/send_email_for_password_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/reset_password/send_email_for_reset_password_cubit.dart';
import 'package:aqar/features/profile/presentation/widgets/email_for_resest_password_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailForRessetPasswordScreen extends StatefulWidget {
  const EmailForRessetPasswordScreen({
    super.key,
  });

  @override
  State<StatefulWidget> createState() {
    return _EmailForRessetPasswordScreen();
  }
}

class _EmailForRessetPasswordScreen
    extends State<EmailForRessetPasswordScreen> {
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocProvider(
      create: (ctx) {
        return SendEmailForResetPasswordCubit(
            sendEmailForPasswordUseCase: SendEmailForPasswordUseCase(
                profileRepository: ProfileRepositoryImpl(
                    profileRemoteDataSource:
                        ProfileRemoteDataSourceWithDio(dio: Dio()),
                    profileLocalDataSource:
                        ProfileLocalDataSourceWithSharedPreferences())));
      },
      child: BlocConsumer<SendEmailForResetPasswordCubit,
          SendEmailForResetPasswordState>(
        listener: (context, state) {
          if (state is SendEmailForResetPasswordFailed) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is SendEmailForResetPasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: AppColors.myGreen,
                content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            EmailForRessetPasswordForm(
              formKey: formState,
              param: context.read<SendEmailForResetPasswordCubit>().param,
              onChanged: (value) {
                setState(() {
                  context.read<SendEmailForResetPasswordCubit>().param = value;
                });
                log('${context.read<SendEmailForResetPasswordCubit>().param.email}');
              },
            ),
            TextButton(
                child: (state is SendEmailForResetPasswordLoading)
                    ? CircularProgressIndicator()
                    : Text(
                        "تم",
                        style: TextStyle(color: AppColors.myBlue),
                      ),
                onPressed: () async {
                  context.read<SendEmailForResetPasswordCubit>().sendEmail();
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.myGreen,
                ))
          ]);
        },
      ),
    ));
  }
}
/*
*  */
