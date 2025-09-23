import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/home.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/login_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/login_cubit.dart';
import 'package:aqar/features/profile/presentation/pages/email_for_password_reset_screen.dart';
import 'package:aqar/features/profile/presentation/pages/register_screen.dart';
import 'package:aqar/features/profile/presentation/widgets/asking_if_register.dart';
import 'package:aqar/features/profile/presentation/widgets/login_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: use_key_in_widget_constructors
class LoginScreen extends StatefulWidget {
  final String? screen;

  LoginScreen(this.screen);

  @override
  State<StatefulWidget> createState() {
    return _LoginScreen();
  }
}

class _LoginScreen extends State<LoginScreen> {
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width / 15;
    final height = MediaQuery.of(context).size.height / 3;
    final paddingWidth = MediaQuery.of(context).size.width / 20;
    final paddingHeight = MediaQuery.of(context).size.height / 20;
    return Scaffold(
        body: Stack(children: [
      //const BackGroundComponent(imageBG: backgroundImage1),
      Padding(
          padding: EdgeInsets.symmetric(
              horizontal: paddingWidth, vertical: paddingHeight),
          child: Align(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: BlocProvider(
                  create: (ctx) {
                    return LoginCubit(
                        loginUseCase: LoginUseCase(
                            profileRepository: ProfileRepositoryImpl(
                                profileRemoteDataSource:
                                    ProfileRemoteDataSourceWithDio(dio: Dio()),
                                profileLocalDataSource:
                                    ProfileLocalDataSourceWithSharedPreferences())));
                  },
                  child: BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is SuccessLogin) {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Home()),
                            (Route<dynamic> route) => false);
                      }
                      if (state is FailedLogin) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      return Column(children: [
                        Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              AppConstants.loginText,
                              style: TextStyle(
                                color: AppColors.myBlue,
                                fontSize: width,
                              ),
                            )),
                        SizedBox(
                          height: height / 20,
                        ),
                        LoginForm(
                          formKey: formState,
                          param: context.read<LoginCubit>().param,
                          onChanged: (value) {
                            setState(
                              () {
                                context.read<LoginCubit>().param = value;
                              },
                            );
                            // ignore: avoid_print
                            print(
                                '${context.read<LoginCubit>().param.password}  ${context.read<LoginCubit>().param.email}');
                          },
                        ),
                        Align(
                            alignment: Alignment.topRight,
                            child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const EmailForRessetPasswordScreen()));
                                },
                                child: const Text(
                                  AppConstants.passwordForget,
                                  style: TextStyle(
                                      color: AppColors.myBlue,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      shadows: [
                                        BoxShadow(
                                            color: AppColors.myBlue,
                                            blurRadius: 1,
                                            blurStyle: BlurStyle.solid)
                                      ]),
                                ))),
                        SizedBox(
                          height: height / 3,
                        ),
                        Column(
                          children: [
                            TextButton(
                              onPressed: () async {
                                final isValid =
                                    formState.currentState!.validate();

                                if (isValid) {
                                  context.read<LoginCubit>().login();
                                }
                              },
                              style: TextButton.styleFrom(
                                  backgroundColor: AppColors.myBlue),
                              child: (state is LoadingLogin)
                                  ? CircularProgressIndicator(
                                      color: AppColors.white,
                                    )
                                  : const Text(
                                      AppConstants.loginText,
                                      style: TextStyle(color: Colors.white),
                                    ),
                            ),
                            AskingIfRegister(
                                mainText: "لا تملك حساب ؟",
                                buttonText: "إنشاء حساب",
                                onPressed: () {
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              RegisterScreen()));
                                }),
                          ],
                        ),
                      ]);
                    },
                  ),
                ),
              ))),
    ]));
  }
}
