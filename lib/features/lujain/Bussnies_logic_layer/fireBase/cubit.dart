import 'package:aqar/features/lujain/Bussnies_logic_layer/fireBase/states.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FireBaseCubit extends Cubit<FireBaseStates> {
  FireBaseCubit() : super(InitialState());

  static FireBaseCubit get(context) => BlocProvider.of(context);

  getDeviceToken() async {
    try {
      print("1--------------");
      emit(LoadDeviceToken());
      String? deviceToken = await FirebaseMessaging.instance.getToken();
      print("2-----------");
      print(deviceToken);
      emit(SuccessDeviceToken());
    } catch (e) {
      print(e.toString());
      emit(ErrorDeviceToken());
    }
  }

  getPermissionToMyApp() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    //this is for apple and web without android
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      //notification
      announcement: false,
      //contant notification
      badge: true,
      //counter to unreded measseages
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
      emit(getPermissionState());
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('User granted provisional permission');
      emit(getPermissionState());
    } else {
      print('User declined or has not accepted permission');
      emit(getPermissionState());
    }
  }

  firebaseMessagingForegroundHandler(context) {
    //رح تضل مفتوحة هي الفانكشن
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // print('Got a message whilst in the foreground!');
      // print('Message data: ${message.data}');
      if (message.notification != null) {
        print(
            'Message also contained a notification: ${message.notification!.title}');
        print(
            'Message also contained a notification: ${message.notification!.body}');
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("${message.notification!.title}"),
          duration: Duration(seconds: 3),
          backgroundColor: Colors.white,
          behavior: SnackBarBehavior.floating,
        ));
      }
    });
  }
}

//
//
// void main() async{
//   WidgetsFlutterBinding.ensureInitialized();
//   await DioHelper.init();
//   await CacheHelper.init();
//   // await Firebase.initializeApp();
//   // await FirBaseApi().initNotifications();
//
//   late bool ?isArb=CacheHelper.getbool(key: 'isArb');
//   print(isArb);
//   bool? isActive=CacheHelper.getbool(key:"isActive");
//   print("ia Active: ${isActive}");
//   String? token=CacheHelper.getString(key:"api_token");
//   print("api_token: ${token}");
//   runApp( MyApp(isArb));
// }
