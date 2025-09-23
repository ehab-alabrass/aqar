import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/cladding/domain/repositories/cladding_repository.dart';
import 'package:dartz/dartz.dart';

import '../entities/config_cladding_entity.dart';

class GetCladdingConfigUseCase {
  final CladdingRepository claddingRepository;

  GetCladdingConfigUseCase({required this.claddingRepository});

  Future<Either<Failure, ConfigCladdingEntity>> call() async =>
      await claddingRepository.getCladdingConfig();
}
