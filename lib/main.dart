import 'dart:developer';
import 'package:aqar/features/profile/presentation/pages/register_screen.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:aqar/features/properties/presentation/pages/add_photos_property_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'features/properties/presentation/pages/add_property_screen.dart';
import 'generated/l10n.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: ThemeData(
          appBarTheme: const AppBarTheme(
              centerTitle: true,
              color: Colors.blue
          )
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
      home: RegisterScreen(),


    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: false,
      ),
      body:BlocProvider(
        create: (_)=>di.obj<ConfigCubit>()..getConfig(),


        child: BlocBuilder<ConfigCubit,ConfigState>(
          builder: (context,state){
            if(state is LoadingConfigState){
              log("loading");

              return const CircularProgressIndicator();
            }
            if(state is SuccessConfigState){
              log("success");
              return Column(children: [
                state.configEntity.msg.roomType!=null?  Center(child:Text(state.configEntity.msg.roomType![0].type.toString(),style: TextStyle(color: Colors.red,fontSize: 10))):Center(),



                Center(child:Text(state.configEntity.status.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.errNum.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.msg.status![0].type.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.msg.direction![0].type.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.msg.categoryRealEstate![0].type.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.msg.workWay![0].toString(),style: TextStyle(color: Colors.red,fontSize: 10))),
                Center(child:Text(state.configEntity.msg.roomType![0].type.toString(),style: TextStyle(color: Colors.red,fontSize: 10))),

              ],);
            }
            if(state is FailedConfigState){
              log("failed");

              return const Center(child:Text('failed'));

            }
            log("another");

            return Center();
          }
          ,),
      )

    );
  }
}
