
import '../../constants/apis.dart';
import '../../dio/dio_helper.dart';

class GetMyOrdersByIndexClass {

  Future<dynamic>   getMyOrdersByIndex(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "auth/get/my_request",
          token:token, body: {
          "type_id":index,
        }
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




  Future<dynamic> getAllOrdersCategories() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
          url:"auth/get-all/type-publications"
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

  Future<dynamic> getAllOperationOrdersCategories() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
          url: "auth/get-all/type-publication-operation",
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