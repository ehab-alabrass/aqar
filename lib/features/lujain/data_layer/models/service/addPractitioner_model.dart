// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

AddPractitionerModel welcomeFromJson(String str) => AddPractitionerModel.fromJson(json.decode(str));

String welcomeToJson(AddPractitionerModel data) => json.encode(data.toJson());

class AddPractitionerModel {
  bool status;
  String errNum;
  String msg;

  AddPractitionerModel({
     required this.status,
     required this.errNum,
     required this.msg,
  });

  factory AddPractitionerModel.fromJson(Map<String, dynamic> json) => AddPractitionerModel(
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
