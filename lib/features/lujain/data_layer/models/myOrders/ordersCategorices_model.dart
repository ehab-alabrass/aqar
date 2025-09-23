// To parse this JSON data, do
//
//     final myOrderesCategoriesModel = myOrderesCategoriesModelFromJson(jsonString);

import 'dart:convert';

OrdersCategoriseModel myOrderesCategoriesModelFromJson(String str) => OrdersCategoriseModel.fromJson(json.decode(str));

String myOrderesCategoriesModelToJson(OrdersCategoriseModel data) => json.encode(data.toJson());

class OrdersCategoriseModel {
  bool status;
  String errNum;
  String msg;
  List<AllTypePublication> allTypePublication;

  OrdersCategoriseModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.allTypePublication,
  });

  factory OrdersCategoriseModel.fromJson(Map<String, dynamic> json) => OrdersCategoriseModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    allTypePublication: List<AllTypePublication>.from(json["all_type_publication"].map((x) => AllTypePublication.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "all_type_publication": List<dynamic>.from(allTypePublication.map((x) => x.toJson())),
  };
}

class AllTypePublication {
  String category;
  List<Type> types;

  AllTypePublication({
    required this.category,
    required this.types,
  });

  factory AllTypePublication.fromJson(Map<String, dynamic> json) => AllTypePublication(
    category: json["category"],
    types: List<Type>.from(json["types"].map((x) => Type.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "category": category,
    "types": List<dynamic>.from(types.map((x) => x.toJson())),
  };
}

class Type {
  int id;
  String type;
  String symbol;

  Type({
    required this.id,
    required this.type,
    required this.symbol,
  });

  factory Type.fromJson(Map<String, dynamic> json) => Type(
    id: json["id"],
    type: json["type"],
    symbol: json["symbol"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "symbol": symbol,
  };
}
