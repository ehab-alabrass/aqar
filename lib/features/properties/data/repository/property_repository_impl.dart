import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  final PropertyRemoteDataSource propertyRemoteDataSource;

  PropertyRepositoryImpl({required this.propertyRemoteDataSource});

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForFastSell(
      int pageNumber) async {
    try {
      final response =
          await propertyRemoteDataSource.getPropertiesForFastSell(pageNumber);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForRent(
      int pageNumber) async {
    try {
      final response =
          await propertyRemoteDataSource.getPropertiesForRent(pageNumber);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PropertyEntity>> getPropertiesForSell(
      int pageNumber) async {
    try {
      final response =
          await propertyRemoteDataSource.getPropertiesForSell(pageNumber);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> sendRequest(RequestParam param) async {
    try {
      final response = await propertyRemoteDataSource.sendRequest(param);
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    } on UnExpectedException {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addProperty(
      PropertyParam param, List<XFile?> oP, List<XFile?> pP) async {
    try {
      final response =
          await propertyRemoteDataSource.addProperty(param, oP, pP);
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    } on ImageSizeException {
      return Left(ImageSizeFailure());
    }
  }
}
