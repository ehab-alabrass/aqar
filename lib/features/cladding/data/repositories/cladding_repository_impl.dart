import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/features/cladding/data/data_sources/remote/cladding_remote_data_source.dart';
import 'package:aqar/features/cladding/domain/entities/config_cladding_entity.dart';
import 'package:aqar/features/cladding/domain/repositories/cladding_repository.dart';
import 'package:dartz/dartz.dart';

class CladdingRepositoryImpl implements CladdingRepository {
  final CladdingRemoteDataSource claddingRemoteDataSource;

  CladdingRepositoryImpl({required this.claddingRemoteDataSource});

  @override
  Future<Either<Failure, ConfigCladdingEntity>> getCladdingConfig() async {
    try {
      final response = await claddingRemoteDataSource.getCladdingConfig();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addCladdingRequest(CladdingParam param) async {
    try {
      final response = await claddingRemoteDataSource.addCladdingRequest(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
