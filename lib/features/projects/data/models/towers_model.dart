import 'package:aqar/features/projects/domain/entities/towers_entity.dart';

class TowersModel extends TowersEntity {
  TowersModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.data});

  factory TowersModel.fromJson(Map<String, dynamic> json) => TowersModel(
        status: json["status"],
        errNum: json["errNum"],
        msg: json["msg"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );
}
