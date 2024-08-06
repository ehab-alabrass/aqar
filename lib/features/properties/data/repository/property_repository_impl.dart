import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:dartz/dartz.dart';

class PropertyRepositoryImpl implements PropertyRepository{
  final PropertyRemoteDataSource propertyRemoteDataSource;

  PropertyRepositoryImpl({required this.propertyRemoteDataSource});

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForFastSell() async{
   try{
     final response = await propertyRemoteDataSource.getPropertiesForFastSell();
     return Right(response);
   }on ServerException{
     return Left(ServerFailure());
   }
  }

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForRent() async{
    try{
      final response = await propertyRemoteDataSource.getPropertiesForRent();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForSell() async{
    try{
      final response = await propertyRemoteDataSource.getPropertiesForSell();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }}

}