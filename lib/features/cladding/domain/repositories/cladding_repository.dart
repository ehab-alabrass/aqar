import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/features/cladding/domain/entities/config_cladding_entity.dart';
import 'package:dartz/dartz.dart';

abstract class CladdingRepository {
  Future<Either<Failure, ConfigCladdingEntity>> getCladdingConfig();

  Future<Either<Failure, Unit>> addCladdingRequest(CladdingParam param);
}
