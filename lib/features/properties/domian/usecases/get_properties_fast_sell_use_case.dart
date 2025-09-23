import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:dartz/dartz.dart';

class GetPropertiesFastSellUseCase {
  final PropertyRepository propertyRepository;

  GetPropertiesFastSellUseCase({required this.propertyRepository});

  Future<Either<Failure, PropertyEntity>> call(int pageNumber) async =>
      await propertyRepository.getPropertiesForFastSell(pageNumber);
}
