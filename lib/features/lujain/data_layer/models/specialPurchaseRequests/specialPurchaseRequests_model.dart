// To parse this JSON data, do
//
//     final specialPurchaseRequestsModel = specialPurchaseRequestsModelFromJson(jsonString);

import 'dart:convert';
import 'dart:developer';

SpecialPurchaseRequestsModel specialPurchaseRequestsModelFromJson(String str) =>
    SpecialPurchaseRequestsModel.fromJson(json.decode(str));

String specialPurchaseRequestsModelToJson(SpecialPurchaseRequestsModel data) =>
    json.encode(data.toJson());

class SpecialPurchaseRequestsModel {
  List<Datum> data;

  SpecialPurchaseRequestsModel({
    required this.data,
  });

  factory SpecialPurchaseRequestsModel.fromJson(Map<String, dynamic> json) {
    log("start covert");

    return SpecialPurchaseRequestsModel(
      data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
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
  TypePublication typePublication;
  CladdingLevel claddingLevel;
  List<Room> room;
  List<CategoryRealEstateType> serviceAndVirtues;
  List<PropertyImage> propertyImages;
  List<CategoryRealEstateType> direction;
  List<dynamic> contact;

  Datum({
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
    required this.typePublication,
    required this.claddingLevel,
    required this.room,
    required this.serviceAndVirtues,
    required this.propertyImages,
    required this.direction,
    required this.contact,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    log("start part convert");
    return Datum(
      id: json["id"],
      serialNumber: json["serial_number"],
      area: json["area"],
      price: json["price"],
      position: json["position"],
      description: json["description"],
      createdAt: DateTime.parse(json["created_at"]),
      address:
          List<Address>.from(json["address"].map((x) => Address.fromJson(x))),
      typeOwner: CategoryRealEstateType.fromJson(json["type_owner"]),
      categoryRealEstateType:
          CategoryRealEstateType.fromJson(json["category_real_estate_type"]),
      typePublication: TypePublication.fromJson(json["type_publication"]),
      claddingLevel: CladdingLevel.fromJson(json["cladding_level"]),
      room: List<Room>.from(json["room"].map((x) => Room.fromJson(x))),
      serviceAndVirtues: List<CategoryRealEstateType>.from(
          json["service_and_virtues"]
              .map((x) => CategoryRealEstateType.fromJson(x))),
      propertyImages: List<PropertyImage>.from(
          json["property_images"].map((x) => PropertyImage.fromJson(x))),
      direction: List<CategoryRealEstateType>.from(
          json["direction"].map((x) => CategoryRealEstateType.fromJson(x))),
      contact: List<dynamic>.from(json["contact"].map((x) => x)),
    );
  }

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
        "type_publication": typePublication.toJson(),
        "cladding_level": claddingLevel.toJson(),
        "room": List<dynamic>.from(room.map((x) => x.toJson())),
        "service_and_virtues":
            List<dynamic>.from(serviceAndVirtues.map((x) => x.toJson())),
        "property_images":
            List<dynamic>.from(propertyImages.map((x) => x.toJson())),
        "direction": List<dynamic>.from(direction.map((x) => x.toJson())),
        "contact": List<dynamic>.from(contact.map((x) => x)),
      };
}

class Address {
  Type type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    log("start part convert address");
    return Address(
      type: typeValues.map[json["type"]]!,
      value: Value.fromJson(json["value"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "type": typeValues.reverse[type],
        "value": value.toJson(),
      };
}

enum Type { GOVERNORATE, REGION, TOWN }

final typeValues = EnumValues({
  "governorate": Type.GOVERNORATE,
  "region": Type.REGION,
  "town": Type.TOWN
});

class Value {
  int id;
  String name;

  Value({
    required this.id,
    required this.name,
  });

  factory Value.fromJson(Map<String, dynamic> json) {
    log("start part convert value");

    return Value(
      id: json["id"],
      name: json["name"],
    );
  }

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

  factory CategoryRealEstateType.fromJson(Map<String, dynamic> json) {
    log("start part convert category");
    return CategoryRealEstateType(
      id: json["id"],
      type: json["type"],
    );
  }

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

  factory CladdingLevel.fromJson(Map<String, dynamic> json) {
    log("start part convert cladding");
    return CladdingLevel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
      };
}

class PropertyImage {
  int id;
  String url;

  PropertyImage({
    required this.id,
    required this.url,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) {
    log("start part convert images");
    return PropertyImage(
      id: json["id"],
      url: json["url"],
    );
  }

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

  factory Room.fromJson(Map<String, dynamic> json) {
    log("start part convert room");
    return Room(
      id: json["id"],
      type: json["type"],
      numberOfRoom: json["number_of_room"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "number_of_room": numberOfRoom,
      };
}

class TypePublication {
  int id;
  String type;
  String symbol;

  TypePublication({
    required this.id,
    required this.type,
    required this.symbol,
  });

  factory TypePublication.fromJson(Map<String, dynamic> json) {
    log("start part convert publication");
    return TypePublication(
      id: json["id"],
      type: json["type"],
      symbol: json["symbol"],
    );
  }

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
