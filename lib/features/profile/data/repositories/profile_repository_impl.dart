import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:aqar/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource profileRemoteDataSource;

  ProfileRepositoryImpl({required this.profileRemoteDataSource});

  @override
  Future<Either<Failure, Unit>> login(UserParam param) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> register(UserParam param,
      XFile?imageProfile) async {
    return await _messgae(() {
      return profileRemoteDataSource.register(param, imageProfile);
    });
  }

  @override
  Future<Either<Failure, Unit>> changePassword(UserParam param) {
    // TODO: implement changePassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> resendEmailVerfiyCode(UserParam param) {
    // TODO: implement resendEmailVerfiyCode
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> verfiyEmail(UserParam param) {
    // TODO: implement verfiyEmail
    throw UnimplementedError();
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
    }
    catch (e) {
      log(e.toString());
      return Left(UnExpectedFailure());
    }
  }
}
