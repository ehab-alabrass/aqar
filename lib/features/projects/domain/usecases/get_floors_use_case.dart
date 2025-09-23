import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/projects/domain/entities/floor_entity.dart';
import 'package:aqar/features/projects/domain/repositories/project_repository.dart';
import 'package:dartz/dartz.dart';

class GetFloorsUseCase {
  final ProjectRepository projectRepository;

  GetFloorsUseCase({required this.projectRepository});

  Future<Either<Failure, FloorEntity>> call(int towerId) async =>
      await projectRepository.getFloors(towerId);
}
