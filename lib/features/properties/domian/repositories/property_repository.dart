import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

abstract class PropertyRepository {
  Future<Either<Failure, PropertyEntity>> getPropertiesForSell(int pageNumber);

  Future<Either<Failure, PropertyEntity>> getPropertiesForFastSell(
      int pageNumber);

  Future<Either<Failure, PropertyEntity>> getPropertiesForRent(int pageNumber);

  Future<Either<Failure, Unit>> sendRequest(RequestParam param);

  Future<Either<Failure, Unit>> addProperty(
      PropertyParam param, List<XFile?> oP, List<XFile?> pP);
}
