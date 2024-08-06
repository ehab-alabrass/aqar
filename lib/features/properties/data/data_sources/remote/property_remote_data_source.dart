import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/features/properties/data/models/property_model.dart';

import 'package:dio/dio.dart';
const String BASE_URL_ = NetworkUrls.baseUrl;
const String FAST_SELL_ = NetworkUrls.getPropertiesForFastSellApiKey;
const String SELL = NetworkUrls.getPropertiesForSellApiKey;
const String RENT = NetworkUrls.getPropertiesForRentApiKey;

abstract class PropertyRemoteDataSource{
 Future<PropertyModel> getPropertiesForSell();
 Future<PropertyModel> getPropertiesForFastSell();
 Future<PropertyModel> getPropertiesForRent();


}

class PropertyRemoteDataSourceWithDio implements PropertyRemoteDataSource{
  final Dio dio;

  PropertyRemoteDataSourceWithDio({required this.dio});
  @override
  Future<PropertyModel> getPropertiesForFastSell() async{
   final response = await dio.get('$BASE_URL_$FAST_SELL_');
   if(response.statusCode == 200){
     return PropertyModel.fromJson(response.data);
   }
   else{
     throw ServerException();
   }
  }

  @override
  Future<PropertyModel> getPropertiesForRent() async{
    final response = await dio.get('$BASE_URL_$RENT');
    if(response.statusCode == 200){
      return PropertyModel.fromJson(response.data);
    }
    else{
      throw ServerException();
    }
  }

  @override
  Future<PropertyModel> getPropertiesForSell()async {
    final response = await dio.get('$BASE_URL_$SELL');
    if(response.statusCode == 200){
      return PropertyModel.fromJson(response.data);
    }
    else{
      throw ServerException();
    }
  }

}