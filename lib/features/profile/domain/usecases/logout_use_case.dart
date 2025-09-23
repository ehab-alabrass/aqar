import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';

class LogoutUseCase {
  final ProfileRepository profileRepository;

  LogoutUseCase({required this.profileRepository});

  Future<Either<Failure, Unit>> call() async =>
      await profileRepository.logout();
}
