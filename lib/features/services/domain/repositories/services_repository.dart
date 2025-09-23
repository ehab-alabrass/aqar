import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

abstract class ServicesRepository {
  Future<Either<Failure, Unit>> addServiceProvider(ServiceProviderParam param,
      List<XFile?> business, List<XFile?> identyfie);
}
