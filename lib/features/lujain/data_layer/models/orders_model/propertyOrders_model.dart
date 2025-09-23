// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

PropertyOrdersModel welcomeFromJson(String str) => PropertyOrdersModel.fromJson(json.decode(str));

String welcomeToJson(PropertyOrdersModel data) => json.encode(data.toJson());

class PropertyOrdersModel {
  bool status;
  String errNum;
  String msg;
  Requests requests;

  PropertyOrdersModel({
     required this.status,
     required this.errNum,
     required this.msg,
     required this.requests,
  });

  factory PropertyOrdersModel.fromJson(Map<String, dynamic> json) => PropertyOrdersModel(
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
    "waiting": List<dynamic>.from(waiting.map((x) => x)),
    "acceptable": List<dynamic>.from(acceptable.map((x) => x.toJson())),
    "unacceptable": List<dynamic>.from(unacceptable.map((x) => x)),
  };
}

class Acceptable {
  int id;
  String serialNumber;
  String status;
  String acceptDate;
  TypeClass typePublication;
  List<dynamic> replay;
  Property property;

  Acceptable({
     required this.id,
     required this.serialNumber,
     required this.status,
     required this.acceptDate,
     required this.typePublication,
     required this.replay,
     required this.property,
  });

  factory Acceptable.fromJson(Map<String, dynamic> json) => Acceptable(
    id: json["id"],
    serialNumber: json["serial_number"],
    status: json["status"],
    acceptDate: json["accept_date"],
    typePublication: TypeClass.fromJson(json["type_publication"]),
    replay: List<dynamic>.from(json["replay"].map((x) => x)),
    property: Property.fromJson(json["property"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "serial_number": serialNumber,
    "status": status,
    "accept_date": acceptDate,
    "type_publication": typePublication.toJson(),
    "replay": List<dynamic>.from(replay.map((x) => x)),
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
  List<Address> address;
  CategoryRealEstateType typeOwner;
  CategoryRealEstateType categoryRealEstateType;
  CladdingLevel claddingLevel;
  List<Room> room;
  List<CategoryRealEstateType> serviceAndVirtues;
  List<PropertyImage> propertyImages;
  List<CategoryRealEstateType> direction;
  Contact contact;

  Property({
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
  });

  factory Property.fromJson(Map<String, dynamic> json) => Property(
    id: json["id"],
    serialNumber: json["serial_number"],
    area: json["area"],
    price: json["price"],
    position: json["position"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    address: List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
    typeOwner: CategoryRealEstateType.fromJson(json["type_owner"]),
    categoryRealEstateType: CategoryRealEstateType.fromJson(json["category_real_estate_type"]),
    claddingLevel: CladdingLevel.fromJson(json["cladding_level"]),
    room: List<Room>.from(json["room"].map((x) => Room.fromJson(x))),
    serviceAndVirtues: List<CategoryRealEstateType>.from(json["service_and_virtues"].map((x) => CategoryRealEstateType.fromJson(x))),
    propertyImages: List<PropertyImage>.from(json["property_images"].map((x) => PropertyImage.fromJson(x))),
    direction: List<CategoryRealEstateType>.from(json["direction"].map((x) => CategoryRealEstateType.fromJson(x))),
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
    "address": List<dynamic>.from(address.map((x) => x.toJson())),
    "type_owner": typeOwner.toJson(),
    "category_real_estate_type": categoryRealEstateType.toJson(),
    "cladding_level": claddingLevel.toJson(),
    "room": List<dynamic>.from(room.map((x) => x.toJson())),
    "service_and_virtues": List<dynamic>.from(serviceAndVirtues.map((x) => x.toJson())),
    "property_images": List<dynamic>.from(propertyImages.map((x) => x.toJson())),
    "direction": List<dynamic>.from(direction.map((x) => x.toJson())),
    "contact": contact.toJson(),
  };
}

class Address {
  TypeEnum? type;
  Value value;

  Address({
     required this.type,
     required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: typeEnumValues.map[json["type"]],
    value: Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": typeEnumValues.reverse[type],
    "value": value.toJson(),
  };
}

enum TypeEnum {
  GOVERNORATE,
  REGION,
  TOWN
}

final typeEnumValues = EnumValues({
  "governorate": TypeEnum.GOVERNORATE,
  "region": TypeEnum.REGION,
  "town": TypeEnum.TOWN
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

class CategoryRealEstateType {
  int id;
  String type;

  CategoryRealEstateType({
     required this.id,
     required this.type,
  });

  factory CategoryRealEstateType.fromJson(Map<String, dynamic> json) => CategoryRealEstateType(
    id: json["id"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
  };
}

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
  String type;
  int numberOfRoom;

  Room({
     required this.id,
     required this.type,
     required this.numberOfRoom,
  });

  factory Room.fromJson(Map<String, dynamic> json) => Room(
    id: json["id"],
    type: json["type"],
    numberOfRoom: json["number_of_room"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "number_of_room": numberOfRoom,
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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
