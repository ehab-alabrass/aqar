import 'package:aqar/features/lujain/constants/apis.dart';

import '../../dio/dio_helper.dart';

class DeleteEnableDisableClass {
  //My Services
  Future<dynamic> DeleteMyService(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "serviceprovider/my_services_provided/delete",
          token: token,
          body: {
            "id": index,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> EnableMyService(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "serviceprovider/change_status/my_provider_service/enable",
          token: token,
          body: {
            "id": index,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> DisableMySrvice(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "serviceprovider/change_status/my_provider_service/disable",
          token: token,
          body: {
            "id": index,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  //My Orders

  Future<dynamic> EditeAddServiceCategoriesOrder({
    required int id,
    String? description,
    String? name,
  }) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "categoryservicerequest/update",
          token: token,
          body: {
            "id": id,
            "description": description,
            "name": name,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> DeleteMyOrder({
    required int type_publication_id,
    required int request_id,
  }) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "auth/delete-my-request",
          token: token,
          body: {
            "type_publication_id": type_publication_id,
            "request_id": request_id,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  //My Property

  Future<dynamic> DeleteMyProperty(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "property/delete-my-property",
          token: token,
          body: {
            "property_id": index,
          });
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> DisableMyProperty(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "property/change-my-property-status",
          token: token,
          body: {"property_id": index, "status_id": 7});
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> EnableMyProperty(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "property/change-my-property-status",
          token: token,
          body: {"property_id": index, "status_id": 6});
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }
}
