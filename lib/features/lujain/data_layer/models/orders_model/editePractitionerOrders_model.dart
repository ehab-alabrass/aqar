// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

EditePractitionerOrdersModel welcomeFromJson(String str) => EditePractitionerOrdersModel.fromJson(json.decode(str));

String welcomeToJson(EditePractitionerOrdersModel data) => json.encode(data.toJson());

class EditePractitionerOrdersModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  EditePractitionerOrdersModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.requests,
  });

  factory EditePractitionerOrdersModel.fromJson(Map<String, dynamic> json) => EditePractitionerOrdersModel(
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
  List<dynamic> waiting;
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
    waiting: List<dynamic>.from(json["waiting"].map((x) => x)),
    acceptable: List<dynamic>.from(json["acceptable"].map((x) => x)),
    unacceptable: List<dynamic>.from(json["unacceptable"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "type": type.toJson(),
    "waiting": List<dynamic>.from(waiting.map((x) => x)),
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
