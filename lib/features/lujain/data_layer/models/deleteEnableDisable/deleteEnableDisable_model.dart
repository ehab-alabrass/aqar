// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

DeleteEnableDisableModel welcomeFromJson(String str) => DeleteEnableDisableModel.fromJson(json.decode(str));

String welcomeToJson(DeleteEnableDisableModel data) => json.encode(data.toJson());

class DeleteEnableDisableModel {
  bool status;
  String errNum;
  String msg;

  DeleteEnableDisableModel({
    required this.status,
    required this.errNum,
    required this.msg,
  });

  factory DeleteEnableDisableModel.fromJson(Map<String, dynamic> json) => DeleteEnableDisableModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
  };
}
