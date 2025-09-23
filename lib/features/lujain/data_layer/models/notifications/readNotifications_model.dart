// To parse this JSON data, do
//
//     final readNotificationModel = readNotificationModelFromJson(jsonString);

import 'dart:convert';

ReadNotificationModel readNotificationModelFromJson(String str) => ReadNotificationModel.fromJson(json.decode(str));

String readNotificationModelToJson(ReadNotificationModel data) => json.encode(data.toJson());

class ReadNotificationModel {
  bool status;
  String errNum;
  String msg;

  ReadNotificationModel({
    required this.status,
    required this.errNum,
    required this.msg,
  });

  factory ReadNotificationModel.fromJson(Map<String, dynamic> json) => ReadNotificationModel(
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
