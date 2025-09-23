import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:aqar/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/update_user/update_user_cubit.dart';
import 'package:aqar/features/profile/presentation/widgets/edit_user_special_information_form.dart';
import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditUserAddress extends StatefulWidget {
  late UserParam param;

  EditUserAddress({super.key, required this.param});

  @override
  State<StatefulWidget> createState() {
    return _EditUserAddress();
  }
}

class _EditUserAddress extends State<EditUserAddress> {
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("المعلومات الشخصية"),
      ),
      body: SingleChildScrollView(
          child: BlocProvider(
        create: (context) {
          return UpdateUserCubit(
              updateProfileUseCase: UpdateProfileUseCase(
                  profileRepository: ProfileRepositoryImpl(
                      profileRemoteDataSource:
                          ProfileRemoteDataSourceWithDio(dio: Dio()),
                      profileLocalDataSource:
                          ProfileLocalDataSourceWithSharedPreferences())),
              param: widget.param);
        },
        child: BlocConsumer<UpdateUserCubit, UpdateUserState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AddressForm(
                  onAddressChange: (value) {
                    context.read<UpdateUserCubit>().param.setGovId(
                          value.governorate.id,
                        );

                    context.read<UpdateUserCubit>().param.setRegId(
                          value.region.id,
                        );
                    context
                        .read<UpdateUserCubit>()
                        .param
                        .setTownId(value.town.id);
                  },
                  height: height,
                  listWidth: width,
                  listHeight: height,
                ),
                TextButton(
                    style:
                        TextButton.styleFrom(backgroundColor: AppColors.myBlue),
                    onPressed: () async {
                      await context.read<UpdateUserCubit>().update();

                      log("${context.read<UpdateUserCubit>().param.email}\n"
                          "${context.read<UpdateUserCubit>().param.father_name}\n"
                          "${context.read<UpdateUserCubit>().param.first_name}\n"
                          "${context.read<UpdateUserCubit>().param.last_name}\n"
                          "${context.read<UpdateUserCubit>().param.phone}\n"
                          "\n");

                      //DateFormat('yyyy-MM-dd', 'en').format(context.read<UpdateUserCubit>().param.birth_date)
                    },
                    child: (state is UpdateUserLoading)
                        ? CircularProgressIndicator(
                            color: AppColors.white,
                          )
                        : Text(
                            "حفظ",
                            style: TextStyle(color: AppColors.white),
                          ))
              ],
            );
          },
        ),
      )),
    );
  }
}
