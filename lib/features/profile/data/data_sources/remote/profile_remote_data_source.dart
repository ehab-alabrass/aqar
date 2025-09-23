import 'dart:developer';
import 'dart:ffi';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/core/utils/dio_option_utils.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:get/utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user_model.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String REGISTR = NetworkUrls.registerApiKey;
const String LOGIN = NetworkUrls.loginApiKey;
const String LOGOUT = NetworkUrls.logOutApiKey;
const String RESET_PASSWORD_ = NetworkUrls.reSetPassword;
const String VERIFY_EMAIL_ = NetworkUrls.verifyEmailApiKey;
const String RE_SEND_CODE_ = NetworkUrls.reSendVerifyCodeApiKey;
const String SEND_EMAIL_FOR_RESET_PASSEORD_ =
    NetworkUrls.sendEmailForResetPasswordApiKey;
const String UPDATE_PROFILE = NetworkUrls.updateProfileApiKey;
const String GET_USER_ = NetworkUrls.getUserInformationApiKey;

abstract class ProfileRemoteDataSource {
  Future<Unit> register(UserParam param, XFile? imageProfile);

  Future<Unit> login(UserParam param);

  Future<Unit> logout();

  Future<Unit> changePassword(UserParam param);

  Future<Unit> verfiyEmail(UserParam param);

  Future<Unit> resendEmailVerfiyCode(UserParam param);

  Future<Unit> sendEmailForResetPassword(UserParam param);

  Future<UserModel> getUserInformation();

  Future<Unit> updateUserInformation(UserParam param);
}

class ProfileRemoteDataSourceWithDio implements ProfileRemoteDataSource {
  final Dio dio;
  final headers = {
    'Accept': 'Application/json',
    'Content-Type': 'Application/json',
    'Authorization': 'Bearer ${di.obj<SharedPreferences>().getString("token")}'
  };

  ProfileRemoteDataSourceWithDio({required this.dio});

  @override
  Future<Unit> changePassword(UserParam param) async {
    final data = param.toJsonReSendPassword();
    final response = await dio.post("$BASE_URL_$RESET_PASSWORD_",
        data: data, options: Options(headers: headers));
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> login(UserParam param) async {
    final data = param.toJsonLogin();
    final response = await dio.post("$BASE_URL_$LOGIN",
        data: data, options: DioOptionUtils().options
        // Options(
        //     headers: {
        //       'Accept': 'application/json',
        //       'Content-Type': 'application/json'
        //     },
        //     responseType: ResponseType.json,
        //     validateStatus: (statusCode) {
        //       if (statusCode == null) {
        //         log("status code null");
        //         return false;
        //       }
        //       if (statusCode == 422) {
        //         log("status code 422"); // your http status code
        //         return true;
        //       }
        //       if (statusCode == 500) {
        //         log("status code 500"); // your http status code
        //         return true;
        //       } else {
        //         log("status code 200=>300");
        //         return statusCode >= 200 && statusCode < 300;
        //       }
        //     })
        );
    log(response.data.toString());
    if (response.statusCode == 200) {
      if (response.data['errNum'] == 403) {
        throw EmailIsNotVerifiedException();
      }
      di
          .obj<SharedPreferences>()
          .setString("token", response.data['user']['token']);

      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> logout() async {
    final response =
        await dio.get("$BASE_URL_$LOGOUT", options: Options(headers: headers));
    if (response.statusCode == 200) {
      di.obj<SharedPreferences>().remove("token");
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> register(UserParam param, XFile? imageProfile) async {
    final data = await param.toJsonRegister(imageProfile);
    final response = await dio.post("$BASE_URL_$REGISTR",
        data: data,
        options: Options(
            headers: headers,
            responseType: ResponseType.json,
            validateStatus: (statusCode) {
              if (statusCode == null) {
                log("status code null");
                return false;
              }
              if (statusCode == 422) {
                log("status code 422"); // your http status code
                return true;
              }
              if (statusCode == 500) {
                log("status code 500"); // your http status code
                return true;
              }
              if (statusCode > 300) {
                log("status code >300"); // your http status code
                return true;
              } else {
                log("status code 200=>300");
                return statusCode >= 200 && statusCode < 300;
              }
            }));
    log(response.toString());

    log(response.toString());
    if (response.statusCode == 200) {
      if (response.data['status'] == true) {
        log(response.data.toString());
        return Future.value(unit);
      } else {
        throw WrongInputException();
      }
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> resendEmailVerfiyCode(UserParam param) async {
    final data = param.toJsonReSendCode();
    final response = await dio.post("$BASE_URL_$RE_SEND_CODE_",
        data: data, options: Options(headers: headers));
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> verfiyEmail(UserParam param) async {
    final data = param.toJsonVerifyEmail();
    final response = await dio.post("$BASE_URL_$VERIFY_EMAIL_", data: data);
    log(response.toString());
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> sendEmailForResetPassword(UserParam param) async {
    final data = param.toJsonReSendCode();
    final response = await dio.post("$BASE_URL_$SEND_EMAIL_FOR_RESET_PASSEORD_",
        data: data, options: Options(headers: headers));
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserModel> getUserInformation() async {
    final response = await dio.get("$BASE_URL_$GET_USER_",
        options: DioOptionUtils().options);
    if (response.statusCode == 200) {
      return UserModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> updateUserInformation(UserParam param) async {
    final data = param.toJsonUpdate();

    final response = await dio.post("$BASE_URL_$UPDATE_PROFILE",
        options: DioOptionUtils().options, data: data);
    log(response.toString());
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
}
