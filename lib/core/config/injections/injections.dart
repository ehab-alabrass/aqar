import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/features/properties/data/data_sources/remote/config_remote_datasource.dart';
import 'package:aqar/features/properties/data/repository/config_repository_impl.dart';
import 'package:aqar/features/properties/domian/repositories/config_repository.dart';
import 'package:aqar/features/properties/domian/usecases/get_config_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/blocs/config_bloc.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';



final obj = GetIt.instance;
Future<void> init()async{
  //cubits
obj.registerFactory<ConfigCubit>(()=>ConfigCubit(getConfigUseCase: obj(),param: obj()));

  //use cases
  obj.registerLazySingleton(()=>GetConfigUseCase( configRepository: obj()));
  //repositories
  obj.registerLazySingleton<ConfigRepository>(()=>ConfigRepositoryImpl( configRemoteDatasource: obj()));
  // obj.registerLazySingleton<UserRepository>(()=>UserRepositoryImpl(remoteDatasource: obj()));
  //data sources
  obj.registerLazySingleton<ConfigRemoteDatasource>(()=>ConfigRemoteDatasourceWithDio(dio:obj() ));
  //core//network info
  //obj.registerLazySingleton<NetworkInfo>(()=>NetworkInfoImpl(obj()));
  //shared preferences
  final shared_preferences = await SharedPreferences.getInstance();
  obj.registerLazySingleton<SharedPreferences>(()=>shared_preferences);
  //http client
 // obj.registerLazySingleton(()=>http.Client());
  //dio
  obj.registerLazySingleton(()=>Dio());
  //internet
 // obj.registerLazySingleton<InternetConnectionChecker>(()=>InternetConnectionChecker());
  //params
  obj.registerLazySingleton(()=>PropertyParam());



}