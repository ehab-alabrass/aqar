import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:dartz/dartz.dart';

import '../repositories/address_repository.dart';

class GetTownsUseCase{
  final AddressRepository addressRepository ;

  GetTownsUseCase({required this.addressRepository});

  Future<Either<Failure,TownEntity>> call(regId)async=>await addressRepository.getTowns(regId);
}