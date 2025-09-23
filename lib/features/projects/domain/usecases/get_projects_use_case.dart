import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/domain/entities/project_entity.dart';
import 'package:aqar/features/projects/domain/repositories/project_repository.dart';
import 'package:dartz/dartz.dart';

class GetProjectsUseCase {
  final ProjectRepository projectRepository;

  GetProjectsUseCase({required this.projectRepository});

  Future<Either<Failure, ProjectEntity>> call() async =>
      await projectRepository.getProjects();
}
