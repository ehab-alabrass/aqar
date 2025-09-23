import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';

class ResendVerifyCodeUseCase {
  final ProfileRepository profileRepository;

  ResendVerifyCodeUseCase({required this.profileRepository});

  Future<Either<Failure, Unit>> call(UserParam param) async =>
      await profileRepository.resendEmailVerfiyCode(param);
}
