// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

OrdersCategoriseModel welcomeFromJson(String str) => OrdersCategoriseModel.fromJson(json.decode(str));

String welcomeToJson(OrdersCategoriseModel data) => json.encode(data.toJson());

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
  int id;
  String type;
  String symbol;

  AllTypePublication({
     required this.id,
     required this.type,
     required this.symbol,
  });

  factory AllTypePublication.fromJson(Map<String, dynamic> json) => AllTypePublication(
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
