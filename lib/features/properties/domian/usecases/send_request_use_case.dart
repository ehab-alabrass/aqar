import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:dartz/dartz.dart';

class SendRequestUseCase {
  final PropertyRepository propertyRepository;

  SendRequestUseCase({required this.propertyRepository});

  Future<Either<Failure, Unit>> call(RequestParam param) async =>
      await propertyRepository.sendRequest(param);
}