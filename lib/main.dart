import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:aqar/core/config/themes/app_theme.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/home/cubit.dart';
import 'package:aqar/features/lujain/dio/dio_helper.dart';
import 'package:aqar/features/lujain/presentaition_layer/screenes/home.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/config/themes/app_colors.dart';

import 'features/lujain/fireBase/firebase.dart';
import 'features/lujain/presentaition_layer/screenes/notifications/notifications.dart';
import 'generated/l10n.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

late final fcMToken;

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// late final String fcMToken;
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message,) async {
  await FireBase().showNotification(message);

  final notification = message.notification;
  if (notification == null) return;
  if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
    print(notification.title);
    print(notification.body);
    print(message.data);
    print("hhhhhhhhhhhhhhhhhhh");
    // FireBase().initAndroidChannel(message);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DioHelper.init();

  await di.init();

//  di.obj<SharedPreferences>().remove("token");
  log("${di.obj<SharedPreferences>().getString("token")}");
  Platform.isAndroid
      ? await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyC5D2E29ePbe5ZqXACi9Sm4JotSJwOUx3Q",
          appId: "1:956445058183:android:4527d586d937b4ad910422",
          messagingSenderId: "956445058183",
          projectId: "aqarservices-ef2e9"))
      : await Firebase.initializeApp();
  await FirebaseMessaging.instance.requestPermission();
  fcMToken = await FirebaseMessaging.instance.getToken();
  print('Token:${fcMToken}');
  FirebaseMessaging.onBackgroundMessage(
      await firebaseMessagingBackgroundHandler);
  await FireBase().initNotifications();
  // await FireBase().initNotifications();
  // await FirebaseMessaging.instance.requestPermission();
  // fcMToken = (await FirebaseMessaging.instance.getToken())!;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) =>
          MultiBlocProvider(
            // builder:(context,Widget){
            //   return MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            // },
            providers: [
              BlocProvider(create: (BuildContext context) => HomeCubit()),
            ],
            child: MaterialApp(
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                locale: const Locale('ar'),
                title: 'Flutter Demo',
                theme: ThemeData(
                  scaffoldBackgroundColor: Colors.white,
                  inputDecorationTheme: InputTheme().theme(),
                  appBarTheme: AppBarTheme(
                    iconTheme: const IconThemeData(color: Colors.white),
                    backgroundColor: Colors.white60,
                    titleTextStyle: TextStyle(
                      color: AppColors.myBlue,
                      fontSize: 29.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    elevation: 0.0,
                  ),
                  textButtonTheme: null,
                  buttonTheme: null,
                  textTheme: TextTheme().apply(fontSizeFactor: 1.sp),
                  // colorScheme: ColorScheme(background: Colors.white60),
                ),
                localizationsDelegates: const [
                  S.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en'), // English
                  Locale('ar'), // Arabic
                ],
                routes: {Notifications.route: (context) => Notifications()},
                home: const Home()),
          ),
    );
  }
}
/*
* MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: ThemeData(
        inputDecorationTheme: InputTheme().theme(),
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textButtonTheme: null,
        buttonTheme: null,
      ),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('ar'), // Arabic
      ],
      home:AddProperty(),
    )*/
