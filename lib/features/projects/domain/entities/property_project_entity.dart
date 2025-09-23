import 'dart:convert';

abstract class PropertyProjectEntity {
  bool? status;
  String? errNum;
  String? msg;
  List<Datum>? data;

  PropertyProjectEntity({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.data,
  });

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "status": status,
        "errNum": errNum,
        "msg": msg,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  int? statusId;
  String? serialNumber;
  int? area;
  int? price;
  String? propertyType;
  String? position;
  dynamic description;
  DateTime? createdAt;
  Floor? floor;
  Tower? tower;
  Status? typeOwner;
  Status? status;
  TypePublication? typePublication;
  CladdingLevel? claddingLevel;
  List<Room>? room;
  List<Photo>? photos;
  List<dynamic>? periods;
  List<Status>? direction;

  Datum({
    this.id,
    this.statusId,
    this.serialNumber,
    this.area,
    this.price,
    this.propertyType,
    this.position,
    this.description,
    this.createdAt,
    this.floor,
    this.tower,
    this.typeOwner,
    this.status,
    this.typePublication,
    this.claddingLevel,
    this.room,
    this.photos,
    this.periods,
    this.direction,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        statusId: json["status-id"],
        serialNumber: json["serial_number"],
        area: json["area"],
        price: json["price"],
        propertyType: json["property_type"],
        position: json["position"],
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        floor: json["floor"] == null ? null : Floor.fromJson(json["floor"]),
        tower: json["tower"] == null ? null : Tower.fromJson(json["tower"]),
        typeOwner: json["type_owner"] == null
            ? null
            : Status.fromJson(json["type_owner"]),
        status: json["status"] == null ? null : Status.fromJson(json["status"]),
        typePublication: json["type_publication"] == null
            ? null
            : TypePublication.fromJson(json["type_publication"]),
        claddingLevel: json["cladding_level"] == null
            ? null
            : CladdingLevel.fromJson(json["cladding_level"]),
        room: json["room"] == null
            ? []
            : List<Room>.from(json["room"]!.map((x) => Room.fromJson(x))),
        photos: json["photos"] == null
            ? []
            : List<Photo>.from(json["photos"]!.map((x) => Photo.fromJson(x))),
        periods: json["periods"] == null
            ? []
            : List<dynamic>.from(json["periods"]!.map((x) => x)),
        direction: json["direction"] == null
            ? []
            : List<Status>.from(
                json["direction"]!.map((x) => Status.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "status-id": statusId,
        "serial_number": serialNumber,
        "area": area,
        "price": price,
        "property_type": propertyType,
        "position": position,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "floor": floor?.toJson(),
        "tower": tower?.toJson(),
        "type_owner": typeOwner?.toJson(),
        "status": status?.toJson(),
        "type_publication": typePublication?.toJson(),
        "cladding_level": claddingLevel?.toJson(),
        "room": room == null
            ? []
            : List<dynamic>.from(room!.map((x) => x.toJson())),
        "photos": photos == null
            ? []
            : List<dynamic>.from(photos!.map((x) => x.toJson())),
        "periods":
            periods == null ? [] : List<dynamic>.from(periods!.map((x) => x)),
        "direction": direction == null
            ? []
            : List<dynamic>.from(direction!.map((x) => x.toJson())),
      };
}

class CladdingLevel {
  int? id;
  String? name;
  String? description;

  CladdingLevel({
    this.id,
    this.name,
    this.description,
  });

  factory CladdingLevel.fromRawJson(String str) =>
      CladdingLevel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class Status {
  int? id;
  String? type;

  Status({
    this.id,
    this.type,
  });

  factory Status.fromRawJson(String str) => Status.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Status.fromJson(Map<String, dynamic> json) => Status(
        id: json["id"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
      };
}

class Floor {
  int? id;
  int? towerId;
  int? floorNumber;
  int? numberOfFlat;
  String? description;

  Floor({
    this.id,
    this.towerId,
    this.floorNumber,
    this.numberOfFlat,
    this.description,
  });

  factory Floor.fromRawJson(String str) => Floor.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Floor.fromJson(Map<String, dynamic> json) => Floor(
        id: json["id"],
        towerId: json["tower_id"],
        floorNumber: json["floor_number"],
        numberOfFlat: json["number_of_flat"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tower_id": towerId,
        "floor_number": floorNumber,
        "number_of_flat": numberOfFlat,
        "description": description,
      };
}

class Photo {
  int? id;
  String? type;
  String? url;

  Photo({
    this.id,
    this.type,
    this.url,
  });

  factory Photo.fromRawJson(String str) => Photo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
        id: json["id"],
        type: json["type"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "url": url,
      };
}

class Room {
  int? id;
  String? type;
  int? numberOfRoom;

  Room({
    this.id,
    this.type,
    this.numberOfRoom,
  });

  factory Room.fromRawJson(String str) => Room.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class Tower {
  int? id;
  String? name;
  String? position;
  String? area;
  String? description;

  Tower({
    this.id,
    this.name,
    this.position,
    this.area,
    this.description,
  });

  factory Tower.fromRawJson(String str) => Tower.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tower.fromJson(Map<String, dynamic> json) => Tower(
        id: json["id"],
        name: json["name"],
        position: json["position"],
        area: json["area"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "position": position,
        "area": area,
        "description": description,
      };
}

class TypePublication {
  int? id;
  String? type;
  String? symbol;

  TypePublication({
    this.id,
    this.type,
    this.symbol,
  });

  factory TypePublication.fromRawJson(String str) =>
      TypePublication.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TypePublication.fromJson(Map<String, dynamic> json) =>
      TypePublication(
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
