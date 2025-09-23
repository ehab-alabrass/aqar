// To parse this JSON data, do
//
//     final operationModel = operationModelFromJson(jsonString);

import 'dart:convert';

CladdingOrdersModel operationModelFromJson(String str) => CladdingOrdersModel.fromJson(json.decode(str));

String operationModelToJson(CladdingOrdersModel data) => json.encode(data.toJson());

class CladdingOrdersModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  CladdingOrdersModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.requests,
  });

  factory CladdingOrdersModel.fromJson(Map<String, dynamic> json) => CladdingOrdersModel(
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
  List<WaitingC> waiting;
  List<WaitingC> acceptable;
  List<WaitingC> unacceptable;

  Requests({
    required this.type,
    required this.waiting,
    required this.acceptable,
    required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: TypeClass.fromJson(json["type"]),
    waiting: List<WaitingC>.from(json["waiting"].map((x) => WaitingC.fromJson(x))),
    acceptable: List<WaitingC>.from(json["acceptable"].map((x)=> WaitingC.fromJson(x))),
    unacceptable: List<WaitingC>.from(json["unacceptable"].map((x) => WaitingC.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "type": type.toJson(),
    "waiting": List<dynamic>.from(waiting.map((x) => x.toJson())),
    "acceptable": List<dynamic>.from(acceptable.map((x) => x)),
    "unacceptable": List<dynamic>.from(unacceptable.map((x) => x)),
  };
}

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

class WaitingC {
  int id;
  String serialNumber;
  String agreeDate;
  String description;
  String position;
  List<Address> address;
  PledgeType pledgeType;
  CategoryType typeOwner;
  CategoryType categoryType;
  List<Photo> photos;
  CategoryType status;

  WaitingC({
    required this.id,
    required this.serialNumber,
    required this.agreeDate,
    required this.description,
    required this.position,
    required this.address,
    required this.pledgeType,
    required this.typeOwner,
    required this.categoryType,
    required this.photos,
    required this.status,
  });

  factory WaitingC.fromJson(Map<String, dynamic> json) => WaitingC(
    id: json["id"],
    serialNumber: json["serial_number"],
    agreeDate: json["agree_date"],
    description: json["description"],
    position: json["position"],
    address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
    pledgeType: PledgeType.fromJson(json["pledge_type"]),
    typeOwner: CategoryType.fromJson(json["type_owner"]),
    categoryType: CategoryType.fromJson(json["categoryType"]),
    photos: List<Photo>.from(json["photos"].map((x) => Photo.fromJson(x))),
    status: CategoryType.fromJson(json["status"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "agree_date": agreeDate,
    "description": description,
    "position": position,
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "pledge_type": pledgeType.toJson(),
    "type_owner": typeOwner.toJson(),
    "categoryType": categoryType.toJson(),
    "photos": List<dynamic>.from(photos.map((x) => x.toJson())),
    "status": status.toJson(),
  };
}

class Address {
  AddressType type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: addressTypeValues.map[json["type"]]!,
    value: Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": addressTypeValues.reverse[type],
    "value": value.toJson(),
  };
}

enum AddressType {
  GOVERNORATE,
  REGION,
  TOWN
}

final addressTypeValues = EnumValues({
  "governorate": AddressType.GOVERNORATE,
  "region": AddressType.REGION,
  "town": AddressType.TOWN
});

class Value {
  int id;
  Name name;

  Value({
    required this.id,
    required this.name,
  });

  factory Value.fromJson(Map<String, dynamic> json) => Value(
    id: json["id"],
    name: nameValues.map[json["name"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": nameValues.reverse[name],
  };
}

enum Name {
  EMPTY,
  NAME,
  PURPLE
}

final nameValues = EnumValues({
  "ريف دمشق": Name.EMPTY,
  "حرستا": Name.NAME,
  "جرمانا": Name.PURPLE
});

class CategoryType {
  int id;
  CategoryTypeType type;

  CategoryType({
    required this.id,
    required this.type,
  });

  factory CategoryType.fromJson(Map<String, dynamic> json) => CategoryType(
    id: json["id"],
    type: categoryTypeTypeValues.map[json["type"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": categoryTypeTypeValues.reverse[type],
  };
}

enum CategoryTypeType {
  EMPTY,
  PURPLE,
  TYPE
}

final categoryTypeTypeValues = EnumValues({
  "مزرعة": CategoryTypeType.EMPTY,
  "طابو أخضر": CategoryTypeType.PURPLE,
  "انتظار": CategoryTypeType.TYPE
});

class Photo {
  int id;
  String url;

  Photo({
    required this.id,
    required this.url,
  });

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
    id: json["id"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
  };
}

class PledgeType {
  int id;
  String name;
  String description;

  PledgeType({
    required this.id,
    required this.name,
    required this.description,
  });

  factory PledgeType.fromJson(Map<String, dynamic> json) => PledgeType(
    id: json["id"],
    name: json["name"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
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
