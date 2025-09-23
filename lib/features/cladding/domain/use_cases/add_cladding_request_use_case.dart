import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/features/cladding/domain/repositories/cladding_repository.dart';
import 'package:dartz/dartz.dart';

class AddCladdingRequestUseCase {
  final CladdingRepository claddingRepository;

  AddCladdingRequestUseCase({required this.claddingRepository});

  Future<Either<Failure, Unit>> call(CladdingParam param) async =>
      await claddingRepository.addCladdingRequest(param);
}
