import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/public_features/address/data/models/governorate_model.dart';
import 'package:aqar/core/public_features/address/data/models/region_model.dart';
import 'package:aqar/core/public_features/address/data/models/town_model.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:dio/dio.dart';

const String GET_GOVERNORATES_ = NetworkUrls.getGovernoratesApiKey;
const String GET_REGIONS_ = NetworkUrls.getRegionsApiKey;
const String GET_TOWNS_ = NetworkUrls.getTownsApiKey;
const String BASE_URL_ = NetworkUrls.baseUrl;

abstract class AddressRemoteDataSource {
  Future<GovernorateModel> getGovernorates();

  Future<RegionModel> getRegions(int govId);

  Future<TownModel> getTowns(int regId);

  Future<GovernorateModel> getGovernoratesActive();

  Future<RegionModel> getRegionsActive(int govId);

  Future<TownModel> getTownsActive(int regId);
}

class AddressRemoteDataSourceWithDio implements AddressRemoteDataSource {
  final Dio dio;

  AddressRemoteDataSourceWithDio({required this.dio});

  @override
  Future<GovernorateModel> getGovernorates() async {
    final response = await dio.get("$BASE_URL_$GET_GOVERNORATES_");
    if (response.statusCode == 200) {
      log(response.data.toString());

      return GovernorateModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<RegionModel> getRegions(int govId) async {
    final response = await dio.get("$BASE_URL_$GET_REGIONS_$govId");
    if (response.statusCode == 200) {
      return RegionModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<TownModel> getTowns(int regId) async {
    final response = await dio.get("$BASE_URL_$GET_TOWNS_$regId");
    if (response.statusCode == 200) {
      return TownModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<GovernorateModel> getGovernoratesActive() async {
    final response = await dio.get("$BASE_URL_$GET_GOVERNORATES_?status=1");
    if (response.statusCode == 200) {
      log(response.data.toString());

      return GovernorateModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<RegionModel> getRegionsActive(int govId) async {
    final response = await dio.get("$BASE_URL_$GET_REGIONS_$govId?status=1");
    if (response.statusCode == 200) {
      return RegionModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<TownModel> getTownsActive(int regId) async {
    final response = await dio.get("$BASE_URL_$GET_TOWNS_$regId?status=1");
    if (response.statusCode == 200) {
      return TownModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
