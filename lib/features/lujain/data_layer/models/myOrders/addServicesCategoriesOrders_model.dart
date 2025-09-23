// // To parse this JSON data, do
// //
// //     final welcome = welcomeFromJson(jsonString);
//
// import 'dart:convert';
//
// AddServicesCategoryOrdersModel welcomeFromJson(String str) => AddServicesCategoryOrdersModel.fromJson(json.decode(str));
//
// String welcomeToJson(AddServicesCategoryOrdersModel data) => json.encode(data.toJson());
//
// class AddServicesCategoryOrdersModel {
//   bool status;
//   String errNum;
//   String msg;
//   Requests requests;
//
//   AddServicesCategoryOrdersModel({
//     required this.status,
//     required this.errNum,
//     required this.msg,
//     required this.requests,
//   });
//
//   factory AddServicesCategoryOrdersModel.fromJson(Map<String, dynamic> json) => AddServicesCategoryOrdersModel(
//     status: json["status"],
//     errNum: json["errNum"],
//     msg: json["msg"],
//     requests: Requests.fromJson(json["requests"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "errNum": errNum,
//     "msg": msg,
//     "requests": requests.toJson(),
//   };
// }
//
// class Requests {
//   TypeClass type;
//   List<Acceptable1> waiting;
//   List<Acceptable1> acceptable;
//   List<Acceptable1> unacceptable;
//
//   Requests({
//     required this.type,
//     required this.waiting,
//     required this.acceptable,
//     required this.unacceptable,
//   });
//
//   factory Requests.fromJson(Map<String, dynamic> json) => Requests(
//     type: TypeClass.fromJson(json["type"]),
//     waiting: List<Acceptable1>.from(json["waiting"].map((x) => Acceptable1.fromJson(x))),
//     acceptable: List<Acceptable1>.from(json["acceptable"].map((x) => Acceptable1.fromJson(x))),
//     unacceptable: List<Acceptable1>.from(json["unacceptable"].map((x) => Acceptable1.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "type": type.toJson(),
//     "waiting": List<dynamic>.from(waiting.map((x) => x.toJson())),
//     "acceptable": List<dynamic>.from(acceptable.map((x) => x.toJson())),
//     "unacceptable": List<dynamic>.from(unacceptable.map((x) => x.toJson())),
//   };
// }
//
// class Acceptable1 {
//   int id;
//   String serialNumber;
//   AcceptableType type;
//   String acceptDate;
//   StatusEnum status;
//   String description;
//   // ServiceProvider? serviceProvider;
//   String categoriesName;
//   List<Reply> replies;
//
//   Acceptable1({
//     required this.id,
//     required this.serialNumber,
//     required this.type,
//     required this.acceptDate,
//     required this.status,
//     required this.description,
//     // required this.serviceProvider,
//     required this.categoriesName,
//     required this.replies,
//   });
//
//   factory Acceptable1.fromJson(Map<String, dynamic> json) => Acceptable1(
//     id: json["id"],
//     serialNumber: json["serial_number"],
//     type: acceptableTypeValues.map[json["type"]]!,
//     acceptDate: json["accept_date"],
//     status: statusEnumValues.map[json["status"]]!,
//     description: json["description"],
//     categoriesName: json["category_name"],
//     // serviceProvider: json["service_provider"] == null ? null : ServiceProvider.fromJson(json["service_provider"]),
//     replies: List<Reply>.from(json["replies"].map((x) => Reply.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "serial_number": serialNumber,
//     "type": acceptableTypeValues.reverse[type],
//     "accept_date": acceptDate,
//     "status": statusEnumValues.reverse[status],
//     "description": description,
//     "category_name": categoriesName,
//     // "service_provider": serviceProvider?.toJson(),
//     "replies": List<dynamic>.from(replies.map((x) => x.toJson())),
//   };
// }
//
// class Reply {
//   int id;
//   Text1 text;
//
//   Reply({
//     required this.id,
//     required this.text,
//   });
//
//   factory Reply.fromJson(Map<String, dynamic> json) => Reply(
//     id: json["id"],
//     text: textValues.map[json["text"]]!,
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "text": textValues.reverse[text],
//   };
// }
//
// enum Text1 {
//   SORRY_THIS_DOES_NOT_COMPLY_WITH_OUR_RULES
// }
//
// final textValues = EnumValues({
//   "Sorry, this does not comply with our rules .": Text1.SORRY_THIS_DOES_NOT_COMPLY_WITH_OUR_RULES
// });
//
// class ServiceProvider {
//   int id;
//   String name;
//   String email;
//   int counterCall;
//   StatusClass status;
//   CategoryService categoryService;
//   List<ContactInformation> contactInformation;
//   List<Address> address;
//   List<IdentyfiePaper> business;
//   List<IdentyfiePaper> identyfiePaper;
//
//   ServiceProvider({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.counterCall,
//     required this.status,
//     required this.categoryService,
//     required this.contactInformation,
//     required this.address,
//     required this.business,
//     required this.identyfiePaper,
//   });
//
//   factory ServiceProvider.fromJson(Map<String, dynamic> json) => ServiceProvider(
//     id: json["id"],
//     name: json["name"],
//     email: json["email"],
//     counterCall: json["counter_call"],
//     status: StatusClass.fromJson(json["status"]),
//     categoryService: CategoryService.fromJson(json["category_service"]),
//     contactInformation: List<ContactInformation>.from(json["contact_information"].map((x) => ContactInformation.fromJson(x))),
//     address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
//     business: List<IdentyfiePaper>.from(json["business"].map((x) => IdentyfiePaper.fromJson(x))),
//     identyfiePaper: List<IdentyfiePaper>.from(json["Identyfie_paper"].map((x) => IdentyfiePaper.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "email": email,
//     "counter_call": counterCall,
//     "status": status.toJson(),
//     "category_service": categoryService.toJson(),
//     "contact_information": List<dynamic>.from(contactInformation.map((x) => x.toJson())),
//     "address": List<dynamic>.from(address.map((x) => x.toJson())),
//     "business": List<dynamic>.from(business.map((x) => x.toJson())),
//     "Identyfie_paper": List<dynamic>.from(identyfiePaper.map((x) => x.toJson())),
//   };
// }
//
// class Address {
//   AddressType type;
//   Value value;
//
//   Address({
//     required this.type,
//     required this.value,
//   });
//
//   factory Address.fromJson(Map<String, dynamic> json) => Address(
//     type: addressTypeValues.map[json["type"]]!,
//     value: Value.fromJson(json["value"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "type": addressTypeValues.reverse[type],
//     "value": value.toJson(),
//   };
// }
//
// enum AddressType {
//   GOVERNORATE
// }
//
// final addressTypeValues = EnumValues({
//   "governorate": AddressType.GOVERNORATE
// });
//
// class Value {
//   int id;
//   Name name;
//
//   Value({
//     required this.id,
//     required this.name,
//   });
//
//   factory Value.fromJson(Map<String, dynamic> json) => Value(
//     id: json["id"],
//     name: nameValues.map[json["name"]]!,
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": nameValues.reverse[name],
//   };
// }
//
// enum Name {
//   EMPTY,
//   NAME
// }
//
// final nameValues = EnumValues({
//   "دمشق": Name.EMPTY,
//   "ريف دمشق": Name.NAME
// });
//
// class IdentyfiePaper {
//   int id;
//   String url;
//
//   IdentyfiePaper({
//     required this.id,
//     required this.url,
//   });
//
//   factory IdentyfiePaper.fromJson(Map<String, dynamic> json) => IdentyfiePaper(
//     id: json["id"],
//     url: json["url"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "url": url,
//   };
// }
//
// class CategoryService {
//   int id;
//   String name;
//   String icon;
//   int isReqIdDocs;
//
//   CategoryService({
//     required this.id,
//     required this.name,
//     required this.icon,
//     required this.isReqIdDocs,
//   });
//
//   factory CategoryService.fromJson(Map<String, dynamic> json) => CategoryService(
//     id: json["id"],
//     name: json["name"],
//     icon: json["icon"],
//     isReqIdDocs: json["is_req_id_docs"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "icon": icon,
//     "is_req_id_docs": isReqIdDocs,
//   };
// }
//
// class ContactInformation {
//   String mobileNumber;
//
//   ContactInformation({
//     required this.mobileNumber,
//   });
//
//   factory ContactInformation.fromJson(Map<String, dynamic> json) => ContactInformation(
//     mobileNumber: json["mobile_number"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "mobile_number": mobileNumber,
//   };
// }
//
// class StatusClass {
//   int id;
//   StatusEnum type;
//
//   StatusClass({
//     required this.id,
//     required this.type,
//   });
//
//   factory StatusClass.fromJson(Map<String, dynamic> json) => StatusClass(
//     id: json["id"],
//     type: statusEnumValues.map[json["type"]]!,
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "type": statusEnumValues.reverse[type],
//   };
// }
//
// enum StatusEnum {
//   EMPTY,
//   FLUFFY,
//   PURPLE,
//   STATUS,
//   STICKY,
//   TENTACLED
// }
//
// final statusEnumValues = EnumValues({
//   "مقبول": StatusEnum.EMPTY,
//   "متاح": StatusEnum.FLUFFY,
//   "انتظار": StatusEnum.PURPLE,
//   "مرفوض": StatusEnum.STATUS,
//   "غير متوفر": StatusEnum.STICKY,
//   "مقفل": StatusEnum.TENTACLED
// });
//
// enum AcceptableType {
//   ADD
// }
//
// final acceptableTypeValues = EnumValues({
//   "add": AcceptableType.ADD
// });
//
// class TypeClass {
//   int id;
//   String type;
//   String symbol;
//
//   TypeClass({
//     required this.id,
//     required this.type,
//     required this.symbol,
//   });
//
//   factory TypeClass.fromJson(Map<String, dynamic> json) => TypeClass(
//     id: json["id"],
//     type: json["type"],
//     symbol: json["symbol"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "type": type,
//     "symbol": symbol,
//   };
// }
//
// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;
//
//   EnumValues(this.map);
//
//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }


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
  List<Waiting> acceptable;
  List<Waiting> unacceptable;

  Requests({
    required this.type,
    required this.waiting,
    required this.acceptable,
    required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: Type.fromJson(json["type"]),
    waiting: List<Waiting>.from(json["waiting"].map((x) => Waiting.fromJson(x))),
    acceptable: List<Waiting>.from(json["acceptable"].map((x) => Waiting.fromJson(x))),
    unacceptable: List<Waiting>.from(json["unacceptable"].map((x) => Waiting.fromJson(x))),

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
