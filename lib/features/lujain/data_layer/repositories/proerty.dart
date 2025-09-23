import 'package:aqar/features/lujain/constants/apis.dart';

import '../../dio/dio_helper.dart';

class PropertyClass {
  Future<dynamic> getMyProperty(int id) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
        url: "auth/get/my_properties",
        body: {"type_id": id},
        token: token,
      );
      // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> getMyCategorise() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
        url: "auth/get-all/status-property",
      );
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
