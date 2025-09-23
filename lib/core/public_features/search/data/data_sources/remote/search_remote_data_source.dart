import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/core/utils/dio_option_utils.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/models/property_model.dart';
import 'package:dio/dio.dart';

const String SERACH_ = NetworkUrls.searchApiKey;
const String BASE_URL_ = NetworkUrls.baseUrl;

abstract class SearchRemoteDataSource {
  Future<PropertyModel> searchOnProperty(String string);
}

class SearchRemoteDataSourceWithDio implements SearchRemoteDataSource {
  final Dio dio;

  SearchRemoteDataSourceWithDio({required this.dio});

  @override
  Future<PropertyModel> searchOnProperty(String string) async {
    log(string);
    final response = await dio.get("$BASE_URL_$SEARCH$string",
        options: DioOptionUtils().options);
    if (response.statusCode == 200) {
      log(response.data.toString());
      return PropertyModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
