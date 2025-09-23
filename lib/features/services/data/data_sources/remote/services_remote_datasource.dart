import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String ADD_SERVICE_PROVIDER = NetworkUrls.addServiceProviderApiKey;

abstract class ServicesRemoteDatasource {
  Future<Unit> addServiceProvider(ServiceProviderParam param,
      List<XFile?> business, List<XFile?> identyfie);
}

class ServicesRemoteDatasourceWithDio implements ServicesRemoteDatasource {
  final Dio dio;

  ServicesRemoteDatasourceWithDio({required this.dio});

  final headers = {
    "Accept": "application/json",
    "Authorization": "Bearer ${di.obj<SharedPreferences>().getString('token')}"
  };

  @override
  Future<Unit> addServiceProvider(ServiceProviderParam param,
      List<XFile?> business, List<XFile?> identyfie) async {
    final body = await param.toJson(business, identyfie);
    final response = await dio.post("$BASE_URL_$ADD_SERVICE_PROVIDER",
        data: body, options: Options(headers: headers));
    log(response.toString());

    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
}
