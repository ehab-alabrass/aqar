// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

AddServiceCategoryModel welcomeFromJson(String str) => AddServiceCategoryModel.fromJson(json.decode(str));

String welcomeToJson(AddServiceCategoryModel data) => json.encode(data.toJson());

class AddServiceCategoryModel {
  bool status;
  String errNum;
  String msg;

  AddServiceCategoryModel({
     required this.status,
     required this.errNum,
     required this.msg,
  });

  factory AddServiceCategoryModel.fromJson(Map<String, dynamic> json) => AddServiceCategoryModel(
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
