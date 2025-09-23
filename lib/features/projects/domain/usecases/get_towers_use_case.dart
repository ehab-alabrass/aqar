import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/domain/entities/towers_entity.dart';
import 'package:aqar/features/projects/domain/repositories/project_repository.dart';
import 'package:dartz/dartz.dart';

class GetTowersUseCase {
  final ProjectRepository projectRepository;

  GetTowersUseCase({required this.projectRepository});

  Future<Either<Failure, TowersEntity>> call(int projectId) async =>
      await projectRepository.getTowers(projectId);
}
