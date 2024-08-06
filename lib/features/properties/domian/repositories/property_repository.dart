import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PropertyRepository{
  Future<Either<Failure,PropertyEntity>> getPropertiesForSell();
  Future<Either<Failure,PropertyEntity>> getPropertiesForFastSell();
  Future<Either<Failure,PropertyEntity>> getPropertiesForRent();

}