import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/features/services/data/data_sources/remote/services_remote_datasource.dart';
import 'package:aqar/features/services/domain/repositories/services_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class ServicesRepositoryImpl implements ServicesRepository {
  final ServicesRemoteDatasource servicesRemoteDatasource;

  ServicesRepositoryImpl({required this.servicesRemoteDatasource});

  @override
  Future<Either<Failure, Unit>> addServiceProvider(ServiceProviderParam param,
      List<XFile?> business, List<XFile?> identyfie) async {
    return await _messgae(() {
      return servicesRemoteDatasource.addServiceProvider(
          param, business, identyfie);
    }

    );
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