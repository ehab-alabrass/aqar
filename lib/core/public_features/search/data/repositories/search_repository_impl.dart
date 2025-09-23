import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/public_features/search/data/data_sources/remote/search_remote_data_source.dart';
import 'package:aqar/core/public_features/search/domian/repositories/search_repository.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:dartz/dartz.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource searchRemoteDataSource;

  SearchRepositoryImpl({required this.searchRemoteDataSource});

  @override
  Future<Either<Failure, PropertyEntity>> searchOnProperty(
      String string) async {
    try {
      final response = await searchRemoteDataSource.searchOnProperty(string);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
