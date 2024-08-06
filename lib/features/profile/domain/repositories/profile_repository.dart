import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/user_param.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepository{
  Future<Either<Failure,Unit>> register(UserParam param);
  Future<Either<Failure,Unit>> login();
  Future<Either<Failure,Unit>> logout();


}