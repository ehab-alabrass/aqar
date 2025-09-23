import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'dart:convert';

abstract class PropertyEntity {
  List<Datum> data;
  Links? links;

  PropertyEntity({
    required this.data,
    required this.links,
  });
}

class Datum {
  int id;
  String serialNumber;
  int area;
  int price;
  String position;
  String description;
  String createdAt;
  TypeOwner typeOwner;
  CategoryRealEstateType categoryRealEstateType;
  TypePublication typePublication;
  CladdingLevel claddingLevel;
  List<Room> room;
  List<Address> address;
  List<ServiceAndVirtues> serviceAndVirtues;
  List<PropertyImage> propertyImages;
  List<Direction> direction;
  List<dynamic>? contact;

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
    List<Room> rooms = json['room'].map<Room>((item) {
      return Room.fromJson(item);
    }).toList();
    List<ServiceAndVirtues> sav =
        json['service_and_virtues'].map<ServiceAndVirtues>((item) {
      return ServiceAndVirtues.fromJson(item);
    }).toList();
    List<PropertyImage> pimg =
        json['property_images'].map<PropertyImage>((item) {
      return PropertyImage.fromJson(item);
    }).toList();
    List<Direction> dirs = json['direction'].map<Direction>((item) {
      return Direction.fromJson(item);
    }).toList();
    List<Address> addresses = json['address'].map<Address>((item) {
      return Address.fromJson(item);
    }).toList();

    return Datum(
        id: json['id'],
        serialNumber: json['serial_number'],
        area: json['area'],
        price: json['price'],
        position: json['position'],
        description: json['description'],
        createdAt: json['created_at'],
        address: addresses,
        typeOwner: TypeOwner.fromJson(json['type_owner']),
        categoryRealEstateType:
            CategoryRealEstateType.fromJson(json['category_real_estate_type']),
        typePublication: TypePublication.fromJson(json['type_publication']),
        claddingLevel: CladdingLevel.fromJson(json['cladding_level']),
        room: rooms,
        serviceAndVirtues: sav,
        propertyImages: pimg,
        direction: dirs,
        contact: null);
  }
}

class Address {
  String type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      type: json['type'],
      value: Value.fromJson(json['value']),
    );
  }
}

class Value {
  int id;
  String name;

  Value({
    required this.id,
    required this.name,
  });

  factory Value.fromJson(Map<String, dynamic> json) {
    return Value(
      id: json['id'],
      name: json['name'],
    );
  }
}

class ServiceAndVirtues {
  int id;
  String type;

  ServiceAndVirtues({
    required this.id,
    required this.type,
  });

  factory ServiceAndVirtues.fromJson(Map<String, dynamic> json) {
    return ServiceAndVirtues(
      id: json['id'],
      type: json['type'],
    );
  }
}

///////////////////////////////////////
class Direction {
  int id;
  String type;

  Direction({
    required this.id,
    required this.type,
  });

  factory Direction.fromJson(Map<String, dynamic> json) {
    return Direction(
      id: json['id'],
      type: json['type'],
    );
  }
}

///////////////////////////////
class TypeOwner {
  int id;
  String type;

  TypeOwner({
    required this.id,
    required this.type,
  });

  factory TypeOwner.fromJson(Map<String, dynamic> json) {
    return TypeOwner(
      id: json['id'],
      type: json['type'],
    );
  }
}

class CategoryRealEstateType {
  int id;
  String type;

  CategoryRealEstateType({
    required this.id,
    required this.type,
  });

  factory CategoryRealEstateType.fromJson(Map<String, dynamic> json) {
    return CategoryRealEstateType(
      id: json['id'],
      type: json['type'],
    );
  }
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
    return CladdingLevel(
        id: json['id'], name: json['name'], description: json['description']);
  }
}

class PropertyImage {
  int id;
  String url;

  PropertyImage({
    required this.id,
    required this.url,
  });

  factory PropertyImage.fromJson(Map<String, dynamic> json) {
    return PropertyImage(
      id: json['id'],
      url: json['url'],
    );
  }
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
    return Room(
        id: json['id'],
        type: json['type'],
        numberOfRoom: json['number_of_room']);
  }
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
    return TypePublication(
        id: json['id'], type: json['type'], symbol: json['symbol']);
  }
}

class Links {
  String? first;
  String? last;
  dynamic prev;
  String? next;

  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  factory Links.fromRawJson(String str) => Links.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Links.fromJson(Map<String, dynamic> json) => Links(
        first: json["first"],
        last: json["last"],
        prev: json["prev"],
        next: json["next"],
      );

  Map<String, dynamic> toJson() => {
        "first": first,
        "last": last,
        "prev": prev,
        "next": next,
      };
}
