import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String REGISTR = NetworkUrls.registerApiKey;
const String LOGIN = NetworkUrls.loginApiKey;
const String LOGOUT = NetworkUrls.logOutApiKey;

abstract class ProfileRemoteDataSource {
  Future<Unit> register(UserParam param, XFile? imageProfile);

  Future<Unit> login(UserParam param);

  Future<Unit> logout();

  Future<Unit> changePassword(UserParam param);

  Future<Unit> verfiyEmail(UserParam param);

  Future<Unit> resendEmailVerfiyCode(UserParam param);
}

class ProfileRemoteDataSourceWithDio implements ProfileRemoteDataSource {
  final Dio dio;
  final headers = {
    'Accept': 'multipart/form-data',
    'Content-Type': 'multipart/form-data',
  };

  ProfileRemoteDataSourceWithDio({required this.dio});

  @override
  Future<Unit> changePassword(UserParam param) {
    // TODO: implement changePassword
    throw UnimplementedError();
  }

  @override
  Future<Unit> login(UserParam param) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<Unit> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Unit> register(UserParam param, XFile? imageProfile) async {
    final data = await param.toJsonRegister(imageProfile);
    final response = await dio.post("$BASE_URL_$REGISTR",
        data: data, options: Options(headers: headers));

    log(response.toString());
    if (response.statusCode == 200) {
      log(response.data.toString());
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> resendEmailVerfiyCode(UserParam param) {
    // TODO: implement resendEmailVerfiyCode
    throw UnimplementedError();
  }

  @override
  Future<Unit> verfiyEmail(UserParam param) {
    // TODO: implement verfiyEmail
    throw UnimplementedError();
  }
}
