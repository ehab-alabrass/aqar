import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/features/profile/domain/entities/user_entity.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserInformationUseCase {
  final ProfileRepository profileRepository;

  GetUserInformationUseCase({required this.profileRepository});

  Future<Either<Failure, UserEntity>> call() async =>
      await profileRepository.getUserInformation();
}
