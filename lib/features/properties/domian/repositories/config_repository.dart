import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ConfigRepository{
  Future<Either<Failure,ConfigEntity>> getConfig();
}