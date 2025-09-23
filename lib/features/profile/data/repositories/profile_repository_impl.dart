import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/domain/entities/user_entity.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource profileRemoteDataSource;
  final ProfileLocalDataSource profileLocalDataSource;

  ProfileRepositoryImpl({
    required this.profileRemoteDataSource,
    required this.profileLocalDataSource,
  });

  @override
  Future<Either<Failure, Unit>> login(UserParam param) async {
    return await _messgae(() {
      return profileRemoteDataSource.login(param);
    });
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      final response = await profileRemoteDataSource.logout();
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> register(
      UserParam param, XFile? imageProfile) async {
    return await _messgae(() {
      return profileRemoteDataSource.register(param, imageProfile);
    });
  }

  @override
  Future<Either<Failure, Unit>> changePassword(UserParam param) async {
    try {
      final response = await profileRemoteDataSource.changePassword(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> resendEmailVerfiyCode(UserParam param) async {
    try {
      final response =
          await profileRemoteDataSource.resendEmailVerfiyCode(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> verfiyEmail(UserParam param) async {
    try {
      final response = await profileRemoteDataSource.verfiyEmail(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, Unit>> _messgae(Future<Unit> Function() fun) async {
    try {
      await fun();

      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    } on WrongInputException {
      return Left(WrongInputFailure());
    } on UthrizedException {
      return Left(UthrizedFailure());
    } on EmailIsNotVerifiedException {
      return Left(EmailIsNotVerifiedFailure());
    } catch (e) {
      log(e.toString());
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> sendEmailForResetPassword(
      UserParam param) async {
    try {
      final response =
          await profileRemoteDataSource.sendEmailForResetPassword(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserInformation() async {
    try {
      final response = await profileRemoteDataSource.getUserInformation();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateUserInformation(UserParam param) async {
    try {
      final response =
          await profileRemoteDataSource.updateUserInformation(param);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
