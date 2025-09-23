import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class AddPropertyUseCase {
  final PropertyRepository propertyRepository;

  AddPropertyUseCase({required this.propertyRepository});

  Future<Either<Failure, Unit>> call(
          PropertyParam param, List<XFile?> oP, List<XFile?> pP) async =>
      await propertyRepository.addProperty(param, oP, pP);
}
