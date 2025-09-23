import '../../constants/apis.dart';
import '../../dio/dio_helper.dart';

class NotificationsClass {
  Future<dynamic> getNotifications() async {
    try {
      print("*1111111");
      final response = await DioHelper.getData(
        url: "get-notification",
      ); // print(response.data);
      print("in services class this is returned response----------");
      //  print(response.toString());
      return response.data;
    } catch (e) {
      print("Error : $e Line : ${e.runtimeType.toString()}");
      return null;
    }
  }

  Future<dynamic> changeReadNotificationsState(int id) async {
    try {
      print("*1111111");
      final response = await DioHelper.postData(
        url: "is-read",
        body: {"notification_id": id},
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
