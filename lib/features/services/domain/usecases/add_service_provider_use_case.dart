import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/features/services/domain/repositories/services_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class AddServiceProviderUseCase{
final ServicesRepository servicesRepository;

  AddServiceProviderUseCase({required this.servicesRepository});

  Future<Either<Failure,Unit>> call(
      ServiceProviderParam param,
      List<XFile> business,
      List<XFile> identyfie
      ) async => await servicesRepository.addServiceProvider(param, business, identyfie);

}