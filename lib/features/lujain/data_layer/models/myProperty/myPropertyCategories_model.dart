// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MyPropertyCategoriesModel welcomeFromJson(String str) => MyPropertyCategoriesModel.fromJson(json.decode(str));

String welcomeToJson(MyPropertyCategoriesModel data) => json.encode(data.toJson());

class MyPropertyCategoriesModel {
  bool status;
  String errNum;
  String msg;
  List<AllStatusProperty> allStatusProperty;

  MyPropertyCategoriesModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.allStatusProperty,
  });

  factory MyPropertyCategoriesModel.fromJson(Map<String, dynamic> json) => MyPropertyCategoriesModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    allStatusProperty: List<AllStatusProperty>.from(json["all_status_property"].map((x) => AllStatusProperty.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "all_status_property": List<dynamic>.from(allStatusProperty.map((x) => x.toJson())),
  };
}

class AllStatusProperty {
  int id;
  String type;
  String category;

  AllStatusProperty({
     required this.id,
     required this.type,
     required this.category,
  });

  factory AllStatusProperty.fromJson(Map<String, dynamic> json) => AllStatusProperty(
    id: json["id"],
    type: json["type"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
  };
}



