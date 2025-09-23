import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/core/utils/dio_option_utils.dart';
import 'package:aqar/features/properties/data/models/property_model.dart';
import 'package:dartz/dartz.dart';

import 'package:dio/dio.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String FAST_SELL_ = NetworkUrls.getPropertiesForFastSellApiKey;
const String SELL = NetworkUrls.getPropertiesForSellApiKey;
const String RENT = NetworkUrls.getPropertiesForRentApiKey;
const String REQUEST = NetworkUrls.propertySendBuyRequest;
const String ADD = NetworkUrls.addPropertyApiKey;
const String SEARCH = NetworkUrls.searchApiKey;

abstract class PropertyRemoteDataSource {
  Future<PropertyModel> getPropertiesForSell(int pageNumber);

  Future<PropertyModel> getPropertiesForFastSell(int pageNumber);

  Future<PropertyModel> getPropertiesForRent(int pageNumber);

  Future<Unit> sendRequest(RequestParam param);

  Future<Unit> addProperty(PropertyParam param, List<XFile?> oP,
      List<XFile?> pP);

  Future<Unit> editProperty();
}

class PropertyRemoteDataSourceWithDio implements PropertyRemoteDataSource {
  final Dio dio;

  PropertyRemoteDataSourceWithDio({required this.dio});

  final headers = {
    'Accept': 'Application/json',
    'Content-Type': 'Application/json',
    'Authorization': 'Bearer ${di.obj<SharedPreferences>().getString("token")}'
  };

  @override
  Future<PropertyModel> getPropertiesForFastSell(int pageNumber) async {
    final response = await dio.get('$BASE_URL_$FAST_SELL_&page=$pageNumber');
    if (response.statusCode == 200) {
      return PropertyModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<PropertyModel> getPropertiesForRent(int pageNumber) async {
    final response = await dio.get('$BASE_URL_$RENT&page=$pageNumber');
    if (response.statusCode == 200) {
      log(response.data.toString());
      return PropertyModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<PropertyModel> getPropertiesForSell(int pageNumber) async {
    final response = await dio.get('$BASE_URL_$SELL&page=$pageNumber');
    log(response.data['data'].toString());
    if (response.statusCode == 200) {
      return PropertyModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> sendRequest(RequestParam param) async {
    final data = param.toJson();
    final response = await dio.post("$BASE_URL_$REQUEST",
        data: data, options: DioOptionUtils().options);
    log(response.toString());
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw UnExpectedException();
    }
  }

  @override
  Future<Unit> addProperty(PropertyParam param, List<XFile?> oP,
      List<XFile?> pP) async {
    final data = await param.toJson(oP, pP);
    try {
      final response = await dio.post("$BASE_URL_$ADD",
          data: data, options: Options(headers: headers));
      log(response.toString());
      if (response.statusCode == 200) {
        return Future.value(unit);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw UnExpectedException();
    }
  }

  @override
  Future<Unit> editProperty() {
    // TODO: implement editProperty
    throw UnimplementedError();
  }
}
