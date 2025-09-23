import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/features/cladding/data/models/config_cladding_model.dart';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;

const String GET_CONFIG_ = NetworkUrls.claddingGetConfigApiKey;
const String CREATE = NetworkUrls.claddingAddRequestApiKey;
const String UPDATE = NetworkUrls.claddingUpdateRequestApiKey;
const String DELETE = NetworkUrls.claddingDeleteRequestApiKey;
const String DELETE_PHOTO = NetworkUrls.claddingDeletePhotosApiKey;
const String ADD_PHOTO = NetworkUrls.claddingAddPhotosApiKey;

abstract class CladdingRemoteDataSource {
  Future<ConfigCladdingModel> getCladdingConfig();

  Future<Unit> addCladdingRequest(CladdingParam param);
}

class CladdingRemoteDataSourceWithDio implements CladdingRemoteDataSource {
  final Dio dio;
  final headers = {
    'Accept': 'Application/json',
    'Content-Type': 'Application/json',
    'Authorization': 'Bearer ${di.obj<SharedPreferences>().getString("token")}'
  };

  CladdingRemoteDataSourceWithDio({required this.dio});

  @override
  Future<ConfigCladdingModel> getCladdingConfig() async {
    final response = await dio.get("$BASE_URL_$GET_CONFIG_",
        options: Options(headers: headers));
    if (response.statusCode == 200) {
      return ConfigCladdingModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> addCladdingRequest(CladdingParam param) async {
    final data = param.toJson();
    final response = await dio.post("$BASE_URL_$CREATE",
        options: Options(headers: headers), data: data);
    if (response.statusCode == 200) {
      log(response.data.toString());
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
}
