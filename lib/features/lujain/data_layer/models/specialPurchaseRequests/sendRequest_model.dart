// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

SendRequestModel welcomeFromJson(String str) => SendRequestModel.fromJson(json.decode(str));

String welcomeToJson(SendRequestModel data) => json.encode(data.toJson());

class SendRequestModel {
  bool status;
  String errNum;
  String msg;

  SendRequestModel({
    required this.status,
    required this.errNum,
    required this.msg,
  });

  factory SendRequestModel.fromJson(Map<String, dynamic> json) => SendRequestModel(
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
