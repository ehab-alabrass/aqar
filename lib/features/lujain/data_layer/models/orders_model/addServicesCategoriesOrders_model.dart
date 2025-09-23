// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

AddServicesCategoryOrdersModel welcomeFromJson(String str) => AddServicesCategoryOrdersModel.fromJson(json.decode(str));

String welcomeToJson(AddServicesCategoryOrdersModel data) => json.encode(data.toJson());

class AddServicesCategoryOrdersModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  AddServicesCategoryOrdersModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.requests,
  });

  factory AddServicesCategoryOrdersModel.fromJson(Map<String, dynamic> json) => AddServicesCategoryOrdersModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    requests: Requests.fromJson(json["requests"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "requests": requests.toJson(),
  };
}

class Requests {
  Type type;
  List<Waiting> waiting;
  List<dynamic> acceptable;
  List<dynamic> unacceptable;

  Requests({
     required this.type,
     required this.waiting,
     required this.acceptable,
     required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: Type.fromJson(json["type"]),
    waiting: List<Waiting>.from(json["waiting"].map((x) => Waiting.fromJson(x))),
    acceptable: List<dynamic>.from(json["acceptable"].map((x) => x)),
    unacceptable: List<dynamic>.from(json["unacceptable"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "type": type.toJson(),
    "waiting": List<dynamic>.from(waiting.map((x) => x.toJson())),
    "acceptable": List<dynamic>.from(acceptable.map((x) => x)),
    "unacceptable": List<dynamic>.from(unacceptable.map((x) => x)),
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

class Waiting {
  int id;
  String serialNumber;
  String type;
  String categoryName;
  String acceptDate;
  String description;
  List<dynamic> replies;

  Waiting({
     required this.id,
     required this.serialNumber,
     required this.type,
     required this.categoryName,
     required this.acceptDate,
     required this.description,
     required this.replies,
  });

  factory Waiting.fromJson(Map<String, dynamic> json) => Waiting(
    id: json["id"],
    serialNumber: json["serial_number"],
    type: json["type"],
    categoryName: json["category_name"],
    acceptDate: json["accept_date"],
    description: json["description"],
    replies: List<dynamic>.from(json["replies"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "type": type,
    "category_name": categoryName,
    "accept_date": acceptDate,
    "description": description,
    "replies": List<dynamic>.from(replies.map((x) => x)),
  };
}
