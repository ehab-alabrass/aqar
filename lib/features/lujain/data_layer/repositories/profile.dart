import 'package:aqar/features/lujain/constants/apis.dart';

import '../../dio/dio_helper.dart';

class ProfileClass {
  Future<dynamic> getProfileInfo() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
        url: "auth/get-user",
      ); // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }
}
