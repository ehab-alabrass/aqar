import 'package:dio/dio.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

class DioHelper {
  static Dio? dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://aqar.services.lino5271.odns.fr/api/",
        // "https://aqarservices.000webhostapp.com/api/",
        // "http://192.168.163.224:8000/api/",
        receiveDataWhenStatusError: true,
        headers: {
          'Accept': 'application/json',
        },
      ),
    );
  }

  static Future<Response> postData(
      {String? url,
      dynamic body,
      String? token,
      Map<String, dynamic>? query}) async {
    dio!.options.headers = {
      'Authorization':
          "Bearer ${di.obj<SharedPreferences>().getString("token")}",
    };
    print(body);
    try {
      print(url);
      return dio!.post(
        url!,
        data: body,
        queryParameters: query,
      );
    } on DioError catch (e) {
      return e.response!;
    }
  }

  static Future<Response> getData({
    String? url,
    Map<String, dynamic>? query,
  }) async {
    Response response;
    dio!.options.headers = {
      'Authorization':
          "Bearer ${di.obj<SharedPreferences>().getString("token")}",
    };
    try {
      response = await dio!.get(url!);
    } on DioError catch (e) {
      return e.response!;
    }
    return response;
  }

  static Future<Response> deleteData({String? url, int? id}) async {
    return dio!.delete(url!, queryParameters: {"id": id});
  }

  static Future<Response> updateData(
      {String? url,
      Map<String, dynamic>? query,
      dynamic body,
      String? token}) async {
    dio!.options.headers = {
      'Authorization':
          "Bearer ${di.obj<SharedPreferences>().getString("token")}",
    };
    return dio!.put(url!, queryParameters: query, data: body);
  }

// static Future<Response> uploadFile(
//     {required String url,
//       Map<String, dynamic>? query,
//       //required XFile file,
//       String? token}) async {
//   FormData data_layer = FormData.fromMap({
//     "file": await MultipartFile.fromFile(file.path,
//        // filename: file.path.split('/').last)
//   });
//
//   return dio.post(url, data_layer: data_layer);
// }
}
