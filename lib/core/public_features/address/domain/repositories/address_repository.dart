import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AddressRepository {
  Future<Either<Failure, GovernorateEntity>> getGovernorates();

  Future<Either<Failure, RegionEntity>> getRegions(int govId);

  Future<Either<Failure, TownEntity>> getTowns(int regId);

  Future<Either<Failure, GovernorateEntity>> getGovernoratesActive();

  Future<Either<Failure, RegionEntity>> getRegionsActive(int govId);

  Future<Either<Failure, TownEntity>> getTownsActive(int regId);
}
