// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

import 'dart:convert';

NotificationModel notificationModelFromJson(String str) => NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) => json.encode(data.toJson());

class NotificationModel {
  bool status;
  String errNum;
  String msg;
  List<NotificationModelDatum> data;

  NotificationModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    data: List<NotificationModelDatum>.from(json["data"].map((x) => NotificationModelDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class NotificationModelDatum {
  int id;
  String title;
  List<DatumDatum> data;
  String type;
  int isRead;
  String description;

  NotificationModelDatum({
    required this.id,
    required this.title,
    required this.data,
    required this.type,
    required this.isRead,
    required this.description,
  });

  factory NotificationModelDatum.fromJson(Map<String, dynamic> json) => NotificationModelDatum(
    id: json["id"],
    title: json["title"],
    data: List<DatumDatum>.from(json["data"].map((x) => DatumDatum.fromJson(x))),
    type: json["type"],
    isRead: json["is_read"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "type": type,
    "is_read": isRead,
    "description": description,
  };
}

class DatumDatum {
  String key;
  String value;

  DatumDatum({
    required this.key,
    required this.value,
  });

  factory DatumDatum.fromJson(Map<String, dynamic> json) => DatumDatum(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}
