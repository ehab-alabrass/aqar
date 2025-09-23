import 'dart:developer';

import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/constatnts/network_urls.dart';
import 'package:aqar/features/projects/data/models/floor_model.dart';
import 'package:aqar/features/projects/data/models/project_model.dart';
import 'package:aqar/features/projects/data/models/property_project_model.dart';
import 'package:aqar/features/projects/data/models/towers_model.dart';
import 'package:dio/dio.dart';

import '../../../../../core/utils/dio_option_utils.dart';

const String BASE_URL_ = NetworkUrls.baseUrl;
const String GET_PROJECTS_ = NetworkUrls.getProjectsApiKey;
const String GET_FLOORS_ = NetworkUrls.getFloorsApiKey;
const String GET_PROPERTIES_ = NetworkUrls.getPropertyForFloorApiKey;
const String GET_TOWERS_ = NetworkUrls.getTowerForProject;

abstract class ProjectRemoteDataSource {
  Future<ProjectModel> getProjects();

  Future<FloorModel> getFloors(int towerId);

  Future<PropertyProjectModel> getProperties(int towerId, int floorNumber);

  Future<TowersModel> getTowers(int projectId);
}

class ProjectRemoteDataSourceWithDio implements ProjectRemoteDataSource {
  final Dio dio;

  ProjectRemoteDataSourceWithDio({required this.dio});

  @override
  Future<ProjectModel> getProjects() async {
    final response =
        await dio.get("$BASE_URL_$GET_PROJECTS_", options: Options());
    if (response.statusCode == 200) {
      log(response.data['data'].length.toString());
      return ProjectModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<FloorModel> getFloors(int towerId) async {
    final data = {
      "tower_id": towerId,
    };
    final response = await dio.post("$BASE_URL_$GET_FLOORS_",
        options: DioOptionUtils().options, data: data);
    if (response.statusCode == 200) {
      log(response.data.toString());
      return FloorModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<PropertyProjectModel> getProperties(
      int towerId, int floorNumber) async {
    final data = {'tower_id': towerId, 'floor_number': floorNumber};

    final response = await dio.post("$BASE_URL_$GET_PROPERTIES_",
        options: DioOptionUtils().options, data: data);
    if (response.statusCode == 200) {
      return PropertyProjectModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<TowersModel> getTowers(int projectId) async {
    final response =
        await dio.get("$BASE_URL_$GET_TOWERS_$projectId", options: Options());
    if (response.statusCode == 200) {
      return TowersModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
