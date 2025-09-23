import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/data/data_sources/remote/address_remote_data_source.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:aqar/core/public_features/address/domain/repositories/address_repository.dart';
import 'package:dartz/dartz.dart';

class AddressRepositoryImpl implements AddressRepository {
  final AddressRemoteDataSource addressRemoteDataSource;

  AddressRepositoryImpl({required this.addressRemoteDataSource});

  @override
  Future<Either<Failure, GovernorateEntity>> getGovernorates() async {
    try {
      final response = await addressRemoteDataSource.getGovernorates();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, RegionEntity>> getRegions(govId) async {
    try {
      final response = await addressRemoteDataSource.getRegions(govId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, TownEntity>> getTowns(regId) async {
    try {
      final response = await addressRemoteDataSource.getTowns(regId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, GovernorateEntity>> getGovernoratesActive() async {
    try {
      final response = await addressRemoteDataSource.getGovernoratesActive();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, RegionEntity>> getRegionsActive(int govId) async {
    try {
      final response = await addressRemoteDataSource.getRegionsActive(govId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, TownEntity>> getTownsActive(int regId) async {
    try {
      final response = await addressRemoteDataSource.getTownsActive(regId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
