import 'package:aqar/features/projects/domain/entities/property_project_entity.dart';

class PropertyProjectModel extends PropertyProjectEntity {
  PropertyProjectModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.data});

  factory PropertyProjectModel.fromJson(Map<String, dynamic> json) =>
      PropertyProjectModel(
        status: json["status"],
        errNum: json["errNum"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );
}
