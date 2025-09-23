// To parse this JSON data, do
//
//     final operationModel = operationModelFromJson(jsonString);

import 'dart:convert';

OperationModel operationModelFromJson(String str) => OperationModel.fromJson(json.decode(str));

String operationModelToJson(OperationModel data) => json.encode(data.toJson());

class OperationModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  OperationModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.requests,
  });

  factory OperationModel.fromJson(Map<String, dynamic> json) => OperationModel(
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
  List<WaitingO> waiting;
  List<WaitingO> acceptable;
  List<WaitingO> unacceptable;

  Requests({
    required this.type,
    required this.waiting,
    required this.acceptable,
    required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: Type.fromJson(json["type"]),
    waiting: List<WaitingO>.from(json["waiting"].map((x) => WaitingO.fromJson(x))),
    acceptable: List<WaitingO>.from(json["acceptable"].map((x)=> WaitingO.fromJson(x))),
    unacceptable: List<WaitingO>.from(json["unacceptable"].map((x) => WaitingO.fromJson(x))),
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

class WaitingO {
  int id;
  int typePublicationId;
  int statusId;
  String acceptDate;
  String serialNumber;
  String phoneNumber;
  String description;
  Status status;
  Type publication;
  List<dynamic> replies;
  Property property;

  WaitingO({
    required this.id,
    required this.typePublicationId,
    required this.statusId,
    required this.acceptDate,
    required this.serialNumber,
    required this.phoneNumber,
    required this.description,
    required this.status,
    required this.publication,
    required this.replies,
    required this.property,
  });

  factory WaitingO.fromJson(Map<String, dynamic> json) => WaitingO(
    id: json["id"],
    typePublicationId: json["type_publication_id"],
    statusId: json["status_id"],
    acceptDate: json["accept_date"],
    serialNumber: json["serial_number"],
    phoneNumber: json["phone_number"],
    description: json["description"],
    status: Status.fromJson(json["status"]),
    publication: Type.fromJson(json["publication"]),
    replies: List<dynamic>.from(json["replies"].map((x) => x)),
    property: Property.fromJson(json["property"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type_publication_id": typePublicationId,
    "status_id": statusId,
    "accept_date": acceptDate,
    "serial_number": serialNumber,
    "phone_number": phoneNumber,
    "description": description,
    "status": status.toJson(),
    "publication": publication.toJson(),
    "replies": List<dynamic>.from(replies.map((x) => x)),
    "property": property.toJson(),
  };
}

class Property {
  int id;
  String serialNumber;
  int area;
  int price;
  String position;
  String description;
  DateTime createdAt;
  Status status;
  TypeOwner typeOwner;
  Type typePublication;
  Contact contact;

  Property({
    required this.id,
    required this.serialNumber,
    required this.area,
    required this.price,
    required this.position,
    required this.description,
    required this.createdAt,
    required this.status,
    required this.typeOwner,
    required this.typePublication,
    required this.contact,
  });

  factory Property.fromJson(Map<String, dynamic> json) => Property(
    id: json["id"],
    serialNumber: json["serial_number"],
    area: json["area"],
    price: json["price"],
    position: json["position"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    status: Status.fromJson(json["status"]),
    typeOwner: TypeOwner.fromJson(json["type_owner"]),
    typePublication: Type.fromJson(json["type_publication"]),
    contact: Contact.fromJson(json["contact"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "area": area,
    "price": price,
    "position": position,
    "description": description,
    "created_at": createdAt.toIso8601String(),
    "status": status.toJson(),
    "type_owner": typeOwner.toJson(),
    "type_publication": typePublication.toJson(),
    "contact": contact.toJson(),
  };
}

class Contact {
  String type;
  String identifier;

  Contact({
    required this.type,
    required this.identifier,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
    type: json["type"],
    identifier: json["identifier"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "identifier": identifier,
  };
}

class Status {
  int id;
  String type;
  String category;

  Status({
    required this.id,
    required this.type,
    required this.category,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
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

class TypeOwner {
  int id;
  String type;

  TypeOwner({
    required this.id,
    required this.type,
  });

  factory TypeOwner.fromJson(Map<String, dynamic> json) => TypeOwner(
    id: json["id"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
  };
}
