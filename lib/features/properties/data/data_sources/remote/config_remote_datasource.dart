import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/features/properties/data/models/ConfigModel.dart';
import 'package:dio/dio.dart';
const String BASE_URL_ = NetworkUrls.baseUrl;
const String GET_CONFIG_ = NetworkUrls.getConfigApiKey;
abstract class ConfigRemoteDatasource{
Future<ConfigModel> getConfig();
}

class ConfigRemoteDatasourceWithDio implements ConfigRemoteDatasource{
final Dio dio;

  ConfigRemoteDatasourceWithDio({required this.dio});
  @override
  Future<ConfigModel> getConfig() async{
  final response = await dio.get('$BASE_URL_$GET_CONFIG_');
  if(response.statusCode == 200){

return ConfigModel.fromJson(response.data);

  }
  else {
    throw ServerException();
  }
  }

}