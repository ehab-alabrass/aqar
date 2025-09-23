// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MyOrderByIdModel welcomeFromJson(String str) => MyOrderByIdModel.fromJson(json.decode(str));

String welcomeToJson(MyOrderByIdModel data) => json.encode(data.toJson());

class MyOrderByIdModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  MyOrderByIdModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.requests,
  });

  factory MyOrderByIdModel.fromJson(Map<String, dynamic> json) => MyOrderByIdModel(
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
  TypeClass type;
  List<Acceptable> waiting;
  List<Acceptable> acceptable;
  List<Acceptable> unacceptable;

  Requests({
     required this.type,
     required this.waiting,
     required this.acceptable,
     required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: TypeClass.fromJson(json["type"]),
    waiting: List<Acceptable>.from(json["waiting"].map((x) => Acceptable.fromJson(x))),
    acceptable: List<Acceptable>.from(json["acceptable"].map((x) => Acceptable.fromJson(x))),
    unacceptable: List<Acceptable>.from(json["unacceptable"].map((x) => Acceptable.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "type": type.toJson(),
    "waiting": List<dynamic>.from(waiting.map((x) => x.toJson())),
    "acceptable": List<dynamic>.from(acceptable.map((x) => x.toJson())),
    "unacceptable": List<dynamic>.from(unacceptable.map((x) => x.toJson())),
  };
}

class Acceptable {
  int id;
  String serialNumber;
  AcceptableType? type;
  String acceptDate;
  StatusEnum ?status;
  String description;
  ServiceProvider serviceProvider;
  List<Reply> replies;

  Acceptable({
     required this.id,
     required this.serialNumber,
     required this.type,
     required this.acceptDate,
     required this.status,
    required this.description,
     required this.serviceProvider,
     required this.replies,
  });

  factory Acceptable.fromJson(Map<String, dynamic> json) => Acceptable(
    id: json["id"],
    serialNumber: json["serial_number"],
    type: acceptableTypeValues.map[json["type"]],
    acceptDate: json["accept_date"],
    status: statusEnumValues.map[json["status"]],
    description: json["description"],
    serviceProvider: ServiceProvider.fromJson(json["service_provider"]),
    replies: List<Reply>.from(json["replies"].map((x) => Reply.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "type": acceptableTypeValues.reverse[type],
    "accept_date": acceptDate,
    "status": statusEnumValues.reverse[status],
    "description": description,
    "service_provider": serviceProvider.toJson(),
    "replies": List<dynamic>.from(replies.map((x) => x.toJson())),
  };
}

class Reply {
  int id;
  String text;

  Reply({
     required this.id,
     required this.text,
  });

  factory Reply.fromJson(Map<String, dynamic> json) => Reply(
    id: json["id"],
    text: json["text"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "text": text,
  };
}

class ServiceProvider {
  int id;
  String name;
  String email;
  StatusClass status;
  CategoryService categoryService;
  List<ContactInformation> contactInformation;
  List<Address> address;
  List<IdentyfiePaper> business;
  List<IdentyfiePaper> identyfiePaper;

  ServiceProvider({
     required this.id,
     required this.name,
     required this.email,
     required this.status,
     required this.categoryService,
     required this.contactInformation,
     required this.address,
     required this.business,
     required this.identyfiePaper,
  });

  factory ServiceProvider.fromJson(Map<String, dynamic> json) => ServiceProvider(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    status: StatusClass.fromJson(json["status"]),
    categoryService: CategoryService.fromJson(json["category_service"]),
    contactInformation: List<ContactInformation>.from(json["contact_information"].map((x) => ContactInformation.fromJson(x))),
    address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
    business: List<IdentyfiePaper>.from(json["business"].map((x) => IdentyfiePaper.fromJson(x))),
    identyfiePaper: List<IdentyfiePaper>.from(json["Identyfie_paper"].map((x) => IdentyfiePaper.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "status": status.toJson(),
    "category_service": categoryService.toJson(),
    "contact_information": List<dynamic>.from(contactInformation.map((x) => x.toJson())),
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "business": List<dynamic>.from(business.map((x) => x.toJson())),
    "Identyfie_paper": List<dynamic>.from(identyfiePaper.map((x) => x.toJson())),
  };
}

class Address {
  AddressType? type;
  Value value;

  Address({
     required this.type,
     required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: addressTypeValues.map[json["type"]],
    value: Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": addressTypeValues.reverse[type],
    "value": value.toJson(),
  };
}

enum AddressType {
  GOVERNORATE
}

final addressTypeValues = EnumValues({
  "governorate": AddressType.GOVERNORATE
});

class Value {
  int id;
  String name;

  Value({
     required this.id,
     required this.name,
  });

  factory Value.fromJson(Map<String, dynamic> json) => Value(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class IdentyfiePaper {
  int id;
  String url;

  IdentyfiePaper({
     required this.id,
     required this.url,
  });

  factory IdentyfiePaper.fromJson(Map<String, dynamic> json) => IdentyfiePaper(
    id: json["id"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
  };
}

class CategoryService {
  int id;
  String name;
  String icon;
  int isReqIdDocs;

  CategoryService({
     required this.id,
     required this.name,
     required this.icon,
     required this.isReqIdDocs,
  });

  factory CategoryService.fromJson(Map<String, dynamic> json) => CategoryService(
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

class ContactInformation {
  String mobileNumber;

  ContactInformation({
     required this.mobileNumber,
  });

  factory ContactInformation.fromJson(Map<String, dynamic> json) => ContactInformation(
    mobileNumber: json["mobile_number"],
  );

  Map<String, dynamic> toJson() => {
    "mobile_number": mobileNumber,
  };
}

class StatusClass {
  int id;
  String type;

  StatusClass({
     required this.id,
     required this.type,
  });

  factory StatusClass.fromJson(Map<String, dynamic> json) => StatusClass(
    id: json["id"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
  };
}

enum StatusEnum {
  EMPTY,
  PURPLE,
  STATUS
}

final statusEnumValues = EnumValues({
  "مقبول": StatusEnum.EMPTY,
  "انتظار": StatusEnum.PURPLE,
  "مرفوض": StatusEnum.STATUS
});

enum AcceptableType {
  ADD
}

final acceptableTypeValues = EnumValues({
  "add": AcceptableType.ADD
});

class TypeClass {
  int id;
  String type;
  String symbol;

  TypeClass({
     required this.id,
     required this.type,
     required this.symbol,
  });

  factory TypeClass.fromJson(Map<String, dynamic> json) => TypeClass(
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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
