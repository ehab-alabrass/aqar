// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

ServiceModel welcomeFromJson(String str) => ServiceModel.fromJson(json.decode(str));

String welcomeToJson(ServiceModel data) => json.encode(data.toJson());

class ServiceModel {
  bool status;
  String errNum;
  String msg;
  List<Category> categories;

  ServiceModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.categories,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    categories: List<Category>.from(json["Categories"].map((x) => Category.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "Categories": List<dynamic>.from(categories.map((x) => x.toJson())),
  };
}

class Category {
  int id;
  String name;
  String icon;
  int isReqIdDocs;

  Category({
     required this.id,
     required this.name,
     required this.icon,
     required this.isReqIdDocs,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    icon: json["icon"],
    isReqIdDocs: json["is_req_id_docs"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "icon": icon,
    "is_req_id_docs": isReqIdDocs,
  };
}
