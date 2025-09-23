import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/get_user_information_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/get_user/get_user_cubit.dart';
import 'package:aqar/features/profile/presentation/pages/edit_user_informaations/edit_user_account_information.dart';
import 'package:aqar/features/profile/presentation/pages/edit_user_informaations/edit_user_address.dart';
import 'package:aqar/features/profile/presentation/pages/edit_user_informaations/edit_user_special_information.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(),
        body: BlocProvider(
          create: (context) {
            return GetUserCubit(
                getUserInformationUseCase: GetUserInformationUseCase(
                    profileRepository: ProfileRepositoryImpl(
                        profileRemoteDataSource:
                            ProfileRemoteDataSourceWithDio(dio: Dio()),
                        profileLocalDataSource:
                            ProfileLocalDataSourceWithSharedPreferences())))
              ..getInformation();
          },
          child: BlocConsumer<GetUserCubit, GetUserState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is GetUserSuccess) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("المعلومات الشخصية"),
                            Text(
                                "الاسم : ${state.entity.user.firstName} ${state.entity.user.fatherName} ${state.entity.user.lastName}"),
                            Text("رقم الموبايل : ${state.entity.user.phone} "),
                            Text(
                                "تاريخ الميلاد  : ${state.entity.user.birthDate} "),
                          ],
                        ),
                        IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          EditUserSpecialInformation(
                                              param:
                                                  UserParam.newUserFromEntity(
                                                      state.entity))));
                            },
                            icon: Icon(
                              Icons.edit,
                              color: AppColors.myBlue,
                            )),
                      ],
                    ),
                    const Divider(),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("معلومات الحساب"),
                              Text(
                                  "البريد الإلكتروني  : ${state.entity.user.email} "),
                            ],
                          ),
                          IconButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            EditUserAccountInformation(
                                                param:
                                                    UserParam.newUserFromEntity(
                                                        state.entity))));
                              },
                              icon: Icon(
                                Icons.edit,
                                color: AppColors.myBlue,
                              )),
                        ]),
                    const Divider(),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(" العنوان"),
                              Text(
                                  "${state.entity.user.address[0].value.name} - ${state.entity.user.address[1].value.name} - ${state.entity.user.address[2].value.name}"),
                            ],
                          ),
                          IconButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => EditUserAddress(
                                            param: UserParam.newUserFromEntity(
                                                state.entity))));
                              },
                              icon: Icon(
                                Icons.edit,
                                color: AppColors.myBlue,
                              )),
                        ]),
                  ],
                );
              }
              if (state is GetUserFailed) {
                return Center(child: Text(state.message));
              }
              if (state is GetUserLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return const Center();
            },
          ),
        ));
  }
}
