import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/domain/entities/property_project_entity.dart';
import 'package:aqar/features/projects/domain/repositories/project_repository.dart';
import 'package:dartz/dartz.dart';

class GetProjectPropertiesUseCase {
  final ProjectRepository projectRepository;

  GetProjectPropertiesUseCase({required this.projectRepository});

  Future<Either<Failure, PropertyProjectEntity>> call(
          int towerId, int floorNumber) async =>
      await projectRepository.getProperties(towerId, floorNumber);
}
