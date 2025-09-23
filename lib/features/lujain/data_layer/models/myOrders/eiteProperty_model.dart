// To parse this JSON data, do
//
//     final editPropertyModel = editPropertyModelFromJson(jsonString);

import 'dart:convert';

EditPropertyModel editPropertyModelFromJson(String str) => EditPropertyModel.fromJson(json.decode(str));

String editPropertyModelToJson(EditPropertyModel data) => json.encode(data.toJson());

class EditPropertyModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  EditPropertyModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.requests,
  });

  factory EditPropertyModel.fromJson(Map<String, dynamic> json) => EditPropertyModel(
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
  List<WaitingEP> waiting;
  List<WaitingEP> acceptable;
  List<WaitingEP> unacceptable;

  Requests({
    required this.type,
    required this.waiting,
    required this.acceptable,
    required this.unacceptable,
  });

  factory Requests.fromJson(Map<String, dynamic> json) => Requests(
    type: TypeClass.fromJson(json["type"]),
    waiting: List<WaitingEP>.from(json["waiting"].map((x) => WaitingEP.fromJson(x))),
    acceptable: List<WaitingEP>.from(json["acceptable"].map((x) => WaitingEP.fromJson(x))),
    unacceptable: List<WaitingEP>.from(json["unacceptable"].map((x) => WaitingEP.fromJson(x))),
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

class WaitingEP {
  int id;
  String serialNumber;
  String typeEdit;
  String acceptDate;
  dynamic newData;
  OldData oldData;
  Status status;
  String description;
  List<dynamic> replies;

  WaitingEP({
    required this.id,
    required this.serialNumber,
    required this.typeEdit,
    required this.acceptDate,
    required this.newData,
    required this.oldData,
    required this.status,
    required this.description,
    required this.replies,
  });

  factory WaitingEP.fromJson(Map<String, dynamic> json) => WaitingEP(
    id: json["id"],
    serialNumber: json["serial_number"],
    typeEdit: json["type_edit"],
    acceptDate: json["accept_date"],
    newData: json["new_data"],
    oldData: OldData.fromJson(json["old_data"]),
    status: Status.fromJson(json["status"]),
    description: json["description"],
    replies: List<dynamic>.from(json["replies"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "type_edit": typeEdit,
    "accept_date": acceptDate,
    "new_data": newData,
    "old_data": oldData.toJson(),
    "status": status.toJson(),
    "description": description,
    "replies": List<dynamic>.from(replies.map((x) => x)),
  };
}

class NewDatum {
  String key;
  int isList;
  dynamic value;

  NewDatum({
    required this.key,
    required this.isList,
    required this.value,
  });

  factory NewDatum.fromJson(Map<String, dynamic> json) => NewDatum(
    key: json["key"],
    isList: json["is_list"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "is_list": isList,
    "value": value,
  };
}

class NewDataClass {
  String id;
  String key;
  int isList;
  String value;

  NewDataClass({
    required this.id,
    required this.key,
    required this.isList,
    required this.value,
  });

  factory NewDataClass.fromJson(Map<String, dynamic> json) => NewDataClass(
    id: json["id"],
    key: json["key"],
    isList: json["is_list"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "key": key,
    "is_list": isList,
    "value": value,
  };
}

class OldData {
  int id;
  String serialNumber;
  int area;
  int price;
  String position;
  String description;
  DateTime createdAt;
  List<Address> address;
  Status typeOwner;
  Status categoryRealEstateType;
  CladdingLevel claddingLevel;
  List<Room> room;
  List<Status> serviceAndVirtues;
  List<PropertyImage> propertyImages;
  List<Status> direction;
  Contact contact;
  String workWay;

  OldData({
    required this.id,
    required this.serialNumber,
    required this.area,
    required this.price,
    required this.position,
    required this.description,
    required this.createdAt,
    required this.address,
    required this.typeOwner,
    required this.categoryRealEstateType,
    required this.claddingLevel,
    required this.room,
    required this.serviceAndVirtues,
    required this.propertyImages,
    required this.direction,
    required this.contact,
    required this.workWay,
  });

  factory OldData.fromJson(Map<String, dynamic> json) => OldData(
    id: json["id"],
    serialNumber: json["serial_number"],
    area: json["area"],
    price: json["price"],
    position: json["position"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
    typeOwner: Status.fromJson(json["type_owner"]),
    categoryRealEstateType: Status.fromJson(json["category_real_estate_type"]),
    claddingLevel: CladdingLevel.fromJson(json["cladding_level"]),
    room: List<Room>.from(json["room"].map((x) => Room.fromJson(x))),
    serviceAndVirtues: List<Status>.from(json["service_and_virtues"].map((x) => Status.fromJson(x))),
    propertyImages: List<PropertyImage>.from(json["property_images"].map((x) => PropertyImage.fromJson(x))),
    direction: List<Status>.from(json["direction"].map((x) => Status.fromJson(x))),
    contact: Contact.fromJson(json["contact"]),
    workWay: json["work_way"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "area": area,
    "price": price,
    "position": position,
    "description": description,
    "created_at": createdAt.toIso8601String(),
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "type_owner": typeOwner.toJson(),
    "category_real_estate_type": categoryRealEstateType.toJson(),
    "cladding_level": claddingLevel.toJson(),
    "room": List<dynamic>.from(room.map((x) => x.toJson())),
    "service_and_virtues": List<dynamic>.from(serviceAndVirtues.map((x) => x.toJson())),
    "property_images": List<dynamic>.from(propertyImages.map((x) => x.toJson())),
    "direction": List<dynamic>.from(direction.map((x) => x.toJson())),
    "contact": contact.toJson(),
    "work_way": workWay,
  };
}

class Address {
  AddressType type;
  ValueClass value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: addressTypeValues.map[json["type"]]!,
    value: ValueClass.fromJson(json["value"]),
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

class ValueClass {
  int id;
  Name name;

  ValueClass({
    required this.id,
    required this.name,
  });

  factory ValueClass.fromJson(Map<String, dynamic> json) => ValueClass(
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
  "داريا": Name.NAME,
  "رائد شعبان": Name.PURPLE
});

class Status {
  int id;
  StatusType type;

  Status({
    required this.id,
    required this.type,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: statusTypeValues.map[json["type"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": statusTypeValues.reverse[type],
  };
}

enum StatusType {
  EMPTY,
  FLUFFY,
  INDECENT,
  INDIGO,
  PURPLE,
  STICKY,
  TENTACLED,
  TYPE
}

final statusTypeValues = EnumValues({
  "مزرعة": StatusType.EMPTY,
  "شرقي": StatusType.FLUFFY,
  "انتظار": StatusType.INDECENT,
  "طابو أسهم": StatusType.INDIGO,
  " شمالي شرقي": StatusType.PURPLE,
  "حديقة": StatusType.STICKY,
  " يحتوي مصعد": StatusType.TENTACLED,
  " جنوبي غربي": StatusType.TYPE
});

class CladdingLevel {
  int id;
  String name;
  String description;

  CladdingLevel({
    required this.id,
    required this.name,
    required this.description,
  });

  factory CladdingLevel.fromJson(Map<String, dynamic> json) => CladdingLevel(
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

class PropertyImage {
  int id;
  String url;

  PropertyImage({
    required this.id,
    required this.url,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) => PropertyImage(
    id: json["id"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
  };
}

class Room {
  int id;
  RoomType type;
  int numberOfRoom;

  Room({
    required this.id,
    required this.type,
    required this.numberOfRoom,
  });

  factory Room.fromJson(Map<String, dynamic> json) => Room(
    id: json["id"],
    type: roomTypeValues.map[json["type"]]!,
    numberOfRoom: json["number_of_room"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": roomTypeValues.reverse[type],
    "number_of_room": numberOfRoom,
  };
}

enum RoomType {
  EMPTY,
  PURPLE,
  TYPE
}

final roomTypeValues = EnumValues({
  "صالون": RoomType.EMPTY,
  "معيشة": RoomType.PURPLE,
  "حمام": RoomType.TYPE
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
