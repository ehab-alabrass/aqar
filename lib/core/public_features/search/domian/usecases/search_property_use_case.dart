import 'package:aqar/core/errors/failures.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/public_features/search/domian/repositories/search_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../../features/properties/domian/entities/property_entity.dart';

class SearchPropertyUseCase {
  final SearchRepository searchRepository;

  SearchPropertyUseCase({required this.searchRepository});

  Future<Either<Failure, PropertyEntity>> call(String string) async =>
      await searchRepository.searchOnProperty(string);
}
