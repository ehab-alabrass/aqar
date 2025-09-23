import 'dart:developer';

import 'package:aqar/features/lujain/Bussnies_logic_layer/profile/state.dart';
import 'package:aqar/features/lujain/data_layer/repositories/profile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data_layer/models/profile/getMainInfo_model.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(InitialState());

  static ProfileCubit get(context) => BlocProvider.of(context);

  ProfileClass profileClass = ProfileClass();
  profileInfoModel? profileinfomodel;

  void getProfileInfo() async {
    try {
      print("1--------------");
      emit(LoadProfileInfoState());
      final profileInfo = await profileClass.getProfileInfo();
      print("2-----------");
      print(profileInfo.toString());
      profileinfomodel = profileInfoModel.fromJson(profileInfo);
      print("3------------");
      print(profileinfomodel!.user);
      emit(SuccessLoadProfileInfoState());
    } catch (e) {
      log("catch");
      print(e.toString());
      emit(ErrorLoadProfileInfoState());
    }
  }

  //referesh
  Future<void> refresh() async {
    await Future.delayed(Duration(seconds: 2));
    getProfileInfo();
    emit(ReFreashState());
    print("refreashed");
  }
}
