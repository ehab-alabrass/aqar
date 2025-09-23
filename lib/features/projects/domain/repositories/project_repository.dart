import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/domain/entities/floor_entity.dart';
import 'package:aqar/features/projects/domain/entities/project_entity.dart';
import 'package:aqar/features/projects/domain/entities/property_project_entity.dart';
import 'package:aqar/features/projects/domain/entities/towers_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ProjectRepository {
  Future<Either<Failure, ProjectEntity>> getProjects();

  Future<Either<Failure, FloorEntity>> getFloors(int towerId);

  Future<Either<Failure, PropertyProjectEntity>> getProperties(
      int towerId, int floorNumber);

  Future<Either<Failure, TowersEntity>> getTowers(int projectId);
}
