import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/repositories/address_repository.dart';
import 'package:dartz/dartz.dart';

class GetGovernorateActiveUseCase {
  final AddressRepository addressRepository;

  GetGovernorateActiveUseCase({required this.addressRepository});

  Future<Either<Failure, GovernorateEntity>> call() async =>
      await addressRepository.getGovernoratesActive();
}
