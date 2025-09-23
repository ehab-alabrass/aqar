import 'package:aqar/features/lujain/constants/apis.dart';

import '../../dio/dio_helper.dart';

class MyServicesClass {
  Future<dynamic> getMyServicesOrdersByIndex(int index) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
          url: "auth/get/my_services_provider_by_category",
          token: token,
          body: {
            "category_id": index,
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

  Future<dynamic> GetMyServicesCategories() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
        url: "auth/get-all/type-publication-property",
        // token: "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiNjIwYzUzM2YyM2YwNDE3Y2E3OWZjZTMyNjlmZTc4ZGY1NmVjNTgxY2JhNThmYjgyYzJmM2MyODQ2ZjhhMWM2Y2NlMmMwNDFlNzQwNzMwNjciLCJpYXQiOjE3MTk2NTEzNjAuODQ2Nzg1LCJuYmYiOjE3MTk2NTEzNjAuODQ2Nzg3LCJleHAiOjE3NTExODczNjAuODM5MzQyLCJzdWIiOiI3Iiwic2NvcGVzIjpbXX0.6XedB5monV_KhoxBT26Kb5vogD5qxpI0sdK5R13y8L8iWErdENpyyrBQZwQrUyOwikcLPVrctVSZRlJgFg0lf_nj7Oi7EGYTReVADm8_T2TeEbEbfSt0LP8NYeJkuT8bCFnXHIEb5HKTJ25kONodVk2mArBe3Ja_vafl5q6hy76K8ulKdTQvcOl4q5DEkOfeuzRpj1WLFrDfSYYl_iHfO5ABkU2uxBhaSh8JFmGtgbYPHtVCEMDPIGmG8_eFzDqiLjQfX0FCI_Ev_yhfXvUmMKzsJ3G96NEzLKbrA3Hu3Aopq2CdSfBYmYiyOHQw16OBQaL0mECsN5IULrPBu7p0g7RvakbDZTN0bGsaBHyP741xNyar3QIFjW6l48Z3x65oKfc7k0VkZoXVGIWF2RrEIYviFErhawa2Z2UQ75rjD5iXB08mQTCvwhENdXH1llp2UwUdK_Y2AF4foDFr0nm3uATeFN9030trhwBNo3H2cyDYSxnQHC3QeLAQwSOGv72Ow1n7VEKjJk1n4vqeepCTcEUNPT_Z3mTBHeKsaquTLeW3yLoZvZ5QBVXjrxzmroB5Nnhg9LjkFIVenuwBZJ3U_2TyvXzX34cufAwptydlZL0huTT1MWxjIOkoIoFk-FJ-8tnmpJ3Iuc-QxxUb5myQCIkCfhzG1y4FEthOMmFrWh8",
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
