import 'package:aqar/features/projects/domain/entities/project_entity.dart';

class ProjectModel extends ProjectEntity {
  ProjectModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.data});

  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
        status: json["status"],
        errNum: json["errNum"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<Project>.from(json["data"]!.map((x) => Project.fromJson(x))),
      );
}
