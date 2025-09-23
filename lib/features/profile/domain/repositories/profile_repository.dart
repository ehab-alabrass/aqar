import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Unit>> register(UserParam param, XFile? imageProfile);

  Future<Either<Failure, Unit>> login(UserParam param);

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, Unit>> changePassword(UserParam param);

  Future<Either<Failure, Unit>> verfiyEmail(UserParam param);

  Future<Either<Failure, Unit>> resendEmailVerfiyCode(UserParam param);

  Future<Either<Failure, Unit>> sendEmailForResetPassword(UserParam param);

  Future<Either<Failure, UserEntity>> getUserInformation();

  Future<Either<Failure, Unit>> updateUserInformation(UserParam param);
}
