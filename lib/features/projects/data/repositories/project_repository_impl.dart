import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/data/data_sources/remote/project_remote_data_source.dart';
import 'package:aqar/features/projects/domain/entities/floor_entity.dart';
import 'package:aqar/features/projects/domain/entities/project_entity.dart';
import 'package:aqar/features/projects/domain/entities/property_project_entity.dart';
import 'package:aqar/features/projects/domain/entities/towers_entity.dart';
import 'package:aqar/features/projects/domain/repositories/project_repository.dart';
import 'package:dartz/dartz.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectRemoteDataSource projectRemoteDataSource;

  ProjectRepositoryImpl({required this.projectRemoteDataSource});

  @override
  Future<Either<Failure, ProjectEntity>> getProjects() async {
    try {
      final response = await projectRemoteDataSource.getProjects();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, FloorEntity>> getFloors(int towerId) async {
    try {
      final response = await projectRemoteDataSource.getFloors(towerId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, PropertyProjectEntity>> getProperties(
      int towerId, int floorNumber) async {
    try {
      final response =
          await projectRemoteDataSource.getProperties(towerId, floorNumber);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, TowersEntity>> getTowers(int projectId) async {
    try {
      final response = await projectRemoteDataSource.getTowers(projectId);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
