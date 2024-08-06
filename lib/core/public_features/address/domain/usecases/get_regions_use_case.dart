import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/repositories/address_repository.dart';
import 'package:dartz/dartz.dart';

class GetRegionsUseCase{
  final AddressRepository addressRepository ;

  GetRegionsUseCase({required this.addressRepository});

  Future<Either<Failure,RegionEntity>> call(int govId)async=>await addressRepository.getRegions(govId);
}