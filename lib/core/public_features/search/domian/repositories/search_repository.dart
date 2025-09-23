import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepository {
  Future<Either<Failure, PropertyEntity>> searchOnProperty(String string);
}
