import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/repositories/address_repository.dart';
import 'package:dartz/dartz.dart';

class GetGovernorateUseCase{
  final AddressRepository addressRepository ;

  GetGovernorateUseCase({required this.addressRepository});

  Future<Either<Failure,GovernorateEntity>> call()async=>await addressRepository.getGovernorates();


}