import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/core/utils/dio_option_utils.dart';
import 'package:dio/dio.dart';

import '../../constants/apis.dart';
import '../../dio/dio_helper.dart';

class SpecialPurchaseRequestsClass {
  Future<dynamic> getSpecialPurchaseRequests() async {
    try {
      print("*1111111");
      final response = await Dio().get(
        "${NetworkUrls.baseUrl}property/get-all-properties-mobile?publication_id=3",
      );
      // print(response.data);
      print(
          "in services class this is returned response special purchase----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e}");
      return null;
    }
  }

  Future<dynamic> sendRequest(
    int propertyId,
    int type_publication_id,
    String serial_number,
    String? description,
    String mobile,
  ) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
        url: "property/property-request",
        body: {
          "property_id": propertyId,
          "type_publication_id": 11,
          "serial_number": serial_number,
          "description": description!,
          "phone_number": mobile,
        },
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
}
