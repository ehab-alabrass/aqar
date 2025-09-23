// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MyServicesModel welcomeFromJson(String str) => MyServicesModel.fromJson(json.decode(str));

String welcomeToJson(MyServicesModel data) => json.encode(data.toJson());

class MyServicesModel {
  bool status;
  String errNum;
  String msg;
  MyServicesProvided myServicesProvided;

  MyServicesModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.myServicesProvided,
  });

  factory MyServicesModel.fromJson(Map<String, dynamic> json) => MyServicesModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    myServicesProvided: MyServicesProvided.fromJson(json["My_services_provided"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "My_services_provided": myServicesProvided.toJson(),
  };
}

class MyServicesProvided {
  List<Available> available;
  List<Available> unavailable;

  MyServicesProvided({
    required this.available,
    required this.unavailable,
  });

  factory MyServicesProvided.fromJson(Map<String, dynamic> json) => MyServicesProvided(
    available: List<Available>.from(json["available"].map((x) => Available.fromJson(x))),
    unavailable: List<Available>.from(json["unavailable"].map((x) => Available.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "available": List<dynamic>.from(available.map((x) => x.toJson())),
    "unavailable": List<dynamic>.from(unavailable.map((x) => x.toJson())),
  };
}

class Available {
  int id;
  String name;
  String email;
  int counterCall;
  Status status;
  CategoryService categoryService;
  List<ContactInformation> contactInformation;
  List<Address> address;
  List<Business> business;
  List<dynamic> identyfiePaper;

  Available({
    required this.id,
    required this.name,
    required this.email,
    required this.counterCall,
    required this.status,
    required this.categoryService,
    required this.contactInformation,
    required this.address,
    required this.business,
    required this.identyfiePaper,
  });

  factory Available.fromJson(Map<String, dynamic> json) => Available(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    counterCall: json["counter_call"],
    status: Status.fromJson(json["status"]),
    categoryService: CategoryService.fromJson(json["category_service"]),
    contactInformation: List<ContactInformation>.from(json["contact_information"].map((x) => ContactInformation.fromJson(x))),
    address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
    business: List<Business>.from(json["business"].map((x) => Business.fromJson(x))),
    identyfiePaper: List<dynamic>.from(json["Identyfie_paper"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "counter_call": counterCall,
    "status": status.toJson(),
    "category_service": categoryService.toJson(),
    "contact_information": List<dynamic>.from(contactInformation.map((x) => x.toJson())),
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "business": List<dynamic>.from(business.map((x) => x.toJson())),
    "Identyfie_paper": List<dynamic>.from(identyfiePaper.map((x) => x)),
  };
}

class Address {
  String type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: json["type"],
    value: Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "value": value.toJson(),
  };
}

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

class Business {
  int id;
  String url;

  Business({
    required this.id,
    required this.url,
  });

  factory Business.fromJson(Map<String, dynamic> json) => Business(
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

class Status {
  int id;
  String type;

  Status({
    required this.id,
    required this.type,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
  };
}
