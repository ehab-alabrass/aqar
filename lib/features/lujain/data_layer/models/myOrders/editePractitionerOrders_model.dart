// To parse this JSON data, do
//
//     final specialPurchaseRequestsModel = specialPurchaseRequestsModelFromJson(jsonString);

import 'dart:convert';

EditePractitionerOrdersModel specialPurchaseRequestsModelFromJson(String str) => EditePractitionerOrdersModel.fromJson(json.decode(str));

String specialPurchaseRequestsModelToJson(EditePractitionerOrdersModel data) => json.encode(data.toJson());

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
  List<WaitingE> waiting;
  List<WaitingE> acceptable;
  List<WaitingE> unacceptable;

  Requests({
    required this.type,
    required this.waiting,
    required this.acceptable,
    required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: Type.fromJson(json["type"]),
    waiting: List<WaitingE>.from(json["waiting"].map((x) => WaitingE.fromJson(x))),
    acceptable: List<WaitingE>.from(json["acceptable"].map((x) => WaitingE.fromJson(x))),
    unacceptable: List<WaitingE>.from(json["unacceptable"].map((x) => WaitingE.fromJson(x))),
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

class WaitingE {
  int id;
  String serialNumber;
  String type;
  String typeEdit;
  String acceptDate;
  String status;
  String description;
  dynamic newData;
  OldData oldData;
  List<dynamic> replies;

  WaitingE({
    required this.id,
    required this.serialNumber,
    required this.type,
    required this.typeEdit,
    required this.acceptDate,
    required this.status,
    required this.description,
    required this.newData,
    required this.oldData,
    required this.replies,
  });

  factory WaitingE.fromJson(Map<String, dynamic> json) => WaitingE(
    id: json["id"],
    serialNumber: json["serial_number"],
    type: json["type"],
    typeEdit: json["type_edit"],
    acceptDate: json["accept_date"],
    status: json["status"],
    description: json["description"],
    newData: json["new_data"],
    oldData: OldData.fromJson(json["old_data"]),
    replies: List<dynamic>.from(json["replies"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "type": type,
    "type_edit": typeEdit,
    "accept_date": acceptDate,
    "status": status,
    "description": description,
    "new_data": newData,
    "old_data": oldData.toJson(),
    "replies": List<dynamic>.from(replies.map((x) => x)),
  };
}

class NewDatum {
  String key;
  dynamic value;

  NewDatum({
    required this.key,
    required this.value,
  });

  factory NewDatum.fromJson(Map<String, dynamic> json) => NewDatum(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}

class ValueValueClass {
  ValueValueClass();

  factory ValueValueClass.fromJson(Map<String, dynamic> json) => ValueValueClass(
  );

  Map<String, dynamic> toJson() => {
  };
}

class NewDataClass {
  String id;
  String key;
  String value;

  NewDataClass({
    required this.id,
    required this.key,
    required this.value,
  });

  factory NewDataClass.fromJson(Map<String, dynamic> json) => NewDataClass(
    id: json["id"],
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "key": key,
    "value": value,
  };
}

class OldData {
  int id;
  String name;
  String email;
  int counterCall;
  Status status;
  CategoryService categoryService;
  List<ContactInformation> contactInformation;
  List<Address> address;
  List<IdentyfiePaper> business;
  List<IdentyfiePaper> identyfiePaper;

  OldData({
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

  factory OldData.fromJson(Map<String, dynamic> json) => OldData(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    counterCall: json["counter_call"],
    status: Status.fromJson(json["status"]),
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
    "counter_call": counterCall,
    "status": status.toJson(),
    "category_service": categoryService.toJson(),
    "contact_information": List<dynamic>.from(contactInformation.map((x) => x.toJson())),
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "business": List<dynamic>.from(business.map((x) => x.toJson())),
    "Identyfie_paper": List<dynamic>.from(identyfiePaper.map((x) => x.toJson())),
  };
}

class Address {
  String type;
  AddressValue value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: json["type"],
    value: AddressValue.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "value": value.toJson(),
  };
}

class AddressValue {
  int id;
  String name;

  AddressValue({
    required this.id,
    required this.name,
  });

  factory AddressValue.fromJson(Map<String, dynamic> json) => AddressValue(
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
