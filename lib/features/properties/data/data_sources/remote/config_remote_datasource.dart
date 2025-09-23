import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/features/properties/data/models/ConfigModel.dart';
import 'package:dio/dio.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String GET_CONFIG_ = NetworkUrls.getConfigApiKey;

abstract class ConfigRemoteDatasource {
  Future<ConfigModel> getConfig();
}

class ConfigRemoteDatasourceWithDio implements ConfigRemoteDatasource {
  final Dio dio;

  ConfigRemoteDatasourceWithDio({required this.dio});

  @override
  Future<ConfigModel> getConfig() async {
    final response = await dio.get('$BASE_URL_$GET_CONFIG_',
        options: Options(
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json'
            },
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
              if (statusCode == 404) {
                log("status code 404"); // your http status code
                return true;
              }
              if (statusCode == 500) {
                log("status code 500"); // your http status code
                return true;
              } else {
                log("status code 200=>300");
                return statusCode >= 200 && statusCode < 300;
              }
            }));
    if (response.statusCode == 200) {
      return ConfigModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
