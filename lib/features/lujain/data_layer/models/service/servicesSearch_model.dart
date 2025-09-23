// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

servicesSearchModel welcomeFromJson(String str) => servicesSearchModel.fromJson(json.decode(str));

String welcomeToJson(servicesSearchModel data) => json.encode(data.toJson());

class servicesSearchModel {
  bool status;
  String errNum;
  String msg;
  List<CategoryService> categoryService;

  servicesSearchModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.categoryService,
  });

  factory servicesSearchModel.fromJson(Map<String, dynamic> json) => servicesSearchModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    categoryService: List<CategoryService>.from(json["Category Service"].map((x) => CategoryService.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "Category Service": List<dynamic>.from(categoryService.map((x) => x.toJson())),
  };
}

class CategoryService {
  int id;
  String name;
  int isReqIdDocs;
  DateTime createdAt;
  DateTime updatedAt;

  CategoryService({
     required this.id,
     required this.name,
     required this.isReqIdDocs,
     required this.createdAt,
     required this.updatedAt,
  });

  factory CategoryService.fromJson(Map<String, dynamic> json) => CategoryService(
    id: json["id"],
    name: json["name"],
    isReqIdDocs: json["is_req_id_docs"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "is_req_id_docs": isReqIdDocs,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
