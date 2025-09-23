import 'package:aqar/features/projects/domain/entities/floor_entity.dart';

class FloorModel extends FloorEntity {
  FloorModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.data});

  factory FloorModel.fromJson(Map<String, dynamic> json) => FloorModel(
        status: json["status"],
        errNum: json["errNum"],
        msg: json["msg"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );
}
