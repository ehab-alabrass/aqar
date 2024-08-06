import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/data/data_sources/remote/config_remote_datasource.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/domian/repositories/config_repository.dart';
import 'package:dartz/dartz.dart';

class ConfigRepositoryImpl implements ConfigRepository{
  final ConfigRemoteDatasource configRemoteDatasource;

  ConfigRepositoryImpl({required this.configRemoteDatasource});
  @override
  Future<Either<Failure, ConfigEntity>> getConfig() async{
   try {
     final response =await configRemoteDatasource.getConfig();
     return Right(response);

   }on ServerException{
     return Left(ServerFailure());
   }
  }

}