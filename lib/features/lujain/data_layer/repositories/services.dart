import 'dart:io';

import '../../constants/apis.dart';
import '../../dio/dio_helper.dart';

class ServicesClass{

  Future<dynamic> getAllServices() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(url:"categoryservice/get_all");
     print(response.data);
     print("in services class this is returned response----------");
    //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> getAllPractitioners(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "categoryservice/get_providers_of_service",
        body: {"id":index},
      );
      print(response.data);
      print("in services class this is returned response----------");
      print(response.toString());
      return response.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<dynamic> services_search(String searchValue) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "categoryservice/search",
        body: {"name":searchValue},
      );
      print(response.data);
      print("in services class this is returned response----------");
      print(response.toString());
      return response.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<dynamic> practitioners_search(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "categoryservice/get_providers_of_service",
        body: {"id":index},
      );
      print(response.data);
      print("in services class this is returned response----------");
      print(response.toString());
      return response.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<dynamic> addServiceCategory(
      {String? name, String ?description}) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "categoryservicerequest/send_add",
        body: {"name": name,"description":description},
        token:token
        ,);
      print(response.data);
      print("in services class this is returned response----------");
      print(response.toString());
      return response.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<dynamic> addPractitioner( {
     String? token,
     String ?name,
    String ?descreption,
    String ?email,
    String? mobile_number,
    int ?category_service_id,
    int ?governorate_id,
    List<File>? business,
    List<File> ?identyfie,
  }) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "serviceproviderrequest/send_add",
        body: {
           "name": name,
          "email":email,
          "category_service_id":category_service_id,
          "descreption":descreption,
          "governorate_id":governorate_id,
          "mobile_number":mobile_number,
        //   "business[0]":business[0],
        //   "business[0]":business[0],
        //   "identyfie[0]":identyfie[0],
        //   "identyfie[0]":identyfie[0],

        },
          token: "Bearer ${token}"
      );
      print(response.data);
      print("in services class this is returned response----------");
      print(response.toString());
      return response.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }



}