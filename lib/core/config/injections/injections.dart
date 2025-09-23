import 'package:aqar/core/public_features/search/data/data_sources/remote/search_remote_data_source.dart';
import 'package:aqar/core/public_features/search/data/repositories/search_repository_impl.dart';
import 'package:aqar/core/public_features/search/domian/usecases/search_property_use_case.dart';
import 'package:aqar/core/public_features/search/presentation/manager/cubits/get_config/get_search_config_cubit.dart';
import 'package:aqar/core/public_features/search/presentation/manager/cubits/search_on_property/search_on_property_cubit.dart';
import 'package:aqar/features/projects/data/data_sources/remote/project_remote_data_source.dart';
import 'package:aqar/features/projects/data/repositories/project_repository_impl.dart';
import 'package:aqar/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:aqar/features/projects/presentation/manager/cubits/get_projects/get_projects_cubit.dart';
import 'package:aqar/features/properties/data/data_sources/remote/config_remote_datasource.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/repository/config_repository_impl.dart';
import 'package:aqar/features/properties/data/repository/property_repository_impl.dart';
import 'package:aqar/features/properties/domian/repositories/config_repository.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:aqar/features/properties/domian/usecases/get_config_use_case.dart';
import 'package:aqar/features/properties/domian/usecases/send_request_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/requests/request_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final obj = GetIt.instance;

Future<void> init() async {
  //cubits
  obj.registerFactory<ConfigCubit>(() => ConfigCubit(getConfigUseCase: obj()));
  obj.registerFactory<GetSearchConfigCubit>(
      () => GetSearchConfigCubit(getConfigUseCase: obj()));
  obj.registerFactory<RequestCubit>(
      () => RequestCubit(sendRequestUseCase: obj()));
  obj.registerFactory<GetProjectsCubit>(
      () => GetProjectsCubit(getProjectsUseCase: obj()));

  obj.registerFactory<SearchOnPropertyCubit>(
      () => SearchOnPropertyCubit(searchPropertyUseCase: obj()));

  //use cases
  obj.registerLazySingleton(
      () => SearchPropertyUseCase(searchRepository: obj()));

  obj.registerLazySingleton(() => GetConfigUseCase(configRepository: obj()));
  obj.registerLazySingleton(
      () => SendRequestUseCase(propertyRepository: obj()));
  obj.registerLazySingleton(() => GetProjectsUseCase(projectRepository: obj()));
  //repositories
  obj.registerLazySingleton<ConfigRepository>(
      () => ConfigRepositoryImpl(configRemoteDatasource: obj()));
  obj.registerLazySingleton<PropertyRepository>(
      () => PropertyRepositoryImpl(propertyRemoteDataSource: obj()));
  obj.registerLazySingleton(
      () => ProjectRepositoryImpl(projectRemoteDataSource: obj()));
  obj.registerLazySingleton(
      () => SearchRepositoryImpl(searchRemoteDataSource: obj()));
  // obj.registerLazySingleton<UserRepository>(()=>UserRepositoryImpl(remoteDatasource: obj()));
  //data sources
  obj.registerLazySingleton<ConfigRemoteDatasource>(
      () => ConfigRemoteDatasourceWithDio(dio: obj()));
  obj.registerLazySingleton<SearchRemoteDataSource>(
      () => SearchRemoteDataSourceWithDio(dio: obj()));
  obj.registerLazySingleton<PropertyRemoteDataSource>(
      () => PropertyRemoteDataSourceWithDio(dio: obj()));
  obj.registerLazySingleton(() => ProjectRemoteDataSourceWithDio(dio: obj()));
  //core//network info
  //obj.registerLazySingleton<NetworkInfo>(()=>NetworkInfoImpl(obj()));
  //shared preferences
  final shared_preferences = await SharedPreferences.getInstance();

  obj.registerLazySingleton<SharedPreferences>(() => shared_preferences);
  ///////////////////////////////notafication token ////////////////////////
  // await FirebaseMessaging.instance.requestPermission();
  // final fcMToken = await FirebaseMessaging.instance.getToken();
  // obj.registerLazySingleton<String>(() => fcMToken!);

  //http client
  // obj.registerLazySingleton(()=>http.Client());
  //dio
  obj.registerLazySingleton(() => Dio());
  //internet
  // obj.registerLazySingleton<InternetConnectionChecker>(()=>InternetConnectionChecker());
  //params
  // obj.registerLazySingleton(() => PropertyParam());
}
