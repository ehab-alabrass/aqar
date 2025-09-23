import 'package:aqar/features/lujain/Bussnies_logic_layer/notifications/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants/apis.dart';
import '../../data_layer/models/notifications/notifications_model.dart';
import '../../data_layer/models/notifications/readNotifications_model.dart';
import '../../data_layer/repositories/getNotifications.dart';

class NotificationsCubit extends Cubit<NotificationsStates> {
  NotificationsCubit() : super(InitialState());

  static NotificationsCubit get(context) => BlocProvider.of(context);

  NotificationsClass notificationsClass = NotificationsClass();
  NotificationModel? notificationModel;

  void getNotification() async {
    isNotReadCount = 0;
    try {
      print("1--------------");
      emit(LoadNotificationsState());
      final notification = await notificationsClass.getNotifications();
      print("2-----------");
      print(notification.toString());
      notificationModel = NotificationModel.fromJson(notification);
      print("3------------");
      print(notificationModel);
      emit(SuccessgetNotificationsState());
      // clearNotifications();
      // addNotifications(notificationModel!.data.cast<Notificationss>());
      for (int i = 0; i < notificationModel!.data.length; i++) {
        if (notificationModel!.data[i].isRead == 0) {
          isNotReadCount++;
        }
      }
      print("is Not Read Count : ${isNotReadCount}");
      setIsNotReadCount();
    } catch (e) {
      print(e.toString());
      emit(ErrorgetNotificationsState());
    }
  }

  void setIsNotReadCount() {
    print("set Is Not Read Count");
    if (isNotReadCount != 0) isShowBadge = true;
    isNotReadCount = isNotReadCount;
    emit(SetIsNotReadCountState());
  }

  ReadNotificationModel? readNotificationModel;

  void changeReadState(int id) async {
    try {
      print("1--------------");
      emit(LoadChangeReadState());
      final notification =
          await notificationsClass.changeReadNotificationsState(id);
      print("2-----------");
      print(notification.toString());
      readNotificationModel = ReadNotificationModel.fromJson(notification);
      print("3------------");
      print(readNotificationModel);
      emit(SuccessChangeReadState());
    } catch (e) {
      print(e.toString());
      emit(ErrorChangeReadState());
    }
  }

  Future<void> refreshNotificationsList() async {
    await Future.delayed(Duration(seconds: 2));
    getNotification();
    emit(ReFreashState());
    print("refreashed");
  }
}
