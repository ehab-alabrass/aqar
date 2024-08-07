import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class RegisterUseCase {
  final ProfileRepository profileRepository;

  RegisterUseCase({required this.profileRepository});

  Future<Either<Failure, Unit>> call(
          UserParam param, XFile? imageProfile) async =>
      await profileRepository.register(param, imageProfile);
}
