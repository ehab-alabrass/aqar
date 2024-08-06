import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/domian/repositories/config_repository.dart';
import 'package:dartz/dartz.dart';

class GetConfigUseCase{
final ConfigRepository configRepository;

  GetConfigUseCase({required this.configRepository});
Future<Either<Failure,ConfigEntity>> call()async =>await configRepository.getConfig();
}