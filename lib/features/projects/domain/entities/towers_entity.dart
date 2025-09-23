import 'dart:convert';

abstract class TowersEntity {
  bool? status;
  String? errNum;
  String? msg;
  Data? data;

  TowersEntity({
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
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? name;
  String? area;
  String? position;
  String? description;
  List<Photo>? photo;
  List<Specification>? specification;
  List<Tower>? towers;
  List<Address>? address;
  int? towerCount;

  Data({
    this.id,
    this.name,
    this.area,
    this.position,
    this.description,
    this.photo,
    this.specification,
    this.towers,
    this.address,
    this.towerCount,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        area: json["area"],
        position: json["position"],
        description: json["description"],
        photo: json["photo"] == null
            ? []
            : List<Photo>.from(json["photo"]!.map((x) => Photo.fromJson(x))),
        specification: json["specification"] == null
            ? []
            : List<Specification>.from(
                json["specification"]!.map((x) => Specification.fromJson(x))),
        towers: json["towers"] == null
            ? []
            : List<Tower>.from(json["towers"]!.map((x) => Tower.fromJson(x))),
        address: json["address"] == null
            ? []
            : List<Address>.from(
                json["address"]!.map((x) => Address.fromJson(x))),
        towerCount: json["tower_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "area": area,
        "position": position,
        "description": description,
        "photo": photo == null
            ? []
            : List<dynamic>.from(photo!.map((x) => x.toJson())),
        "specification": specification == null
            ? []
            : List<dynamic>.from(specification!.map((x) => x.toJson())),
        "towers": towers == null
            ? []
            : List<dynamic>.from(towers!.map((x) => x.toJson())),
        "address": address == null
            ? []
            : List<dynamic>.from(address!.map((x) => x.toJson())),
        "tower_count": towerCount,
      };
}

class Address {
  String? type;
  Value? value;

  Address({
    this.type,
    this.value,
  });

  factory Address.fromRawJson(String str) => Address.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        type: json["type"],
        value: json["value"] == null ? null : Value.fromJson(json["value"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "value": value?.toJson(),
      };
}

class Value {
  int? id;
  String? name;

  Value({
    this.id,
    this.name,
  });

  factory Value.fromRawJson(String str) => Value.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Value.fromJson(Map<String, dynamic> json) => Value(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Photo {
  int? id;
  Type? type;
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
        type: typeValues.map[json["type"]]!,
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": typeValues.reverse[type],
        "url": url,
      };
}

enum Type { PLANNING, SHOWING }

final typeValues =
    EnumValues({"planning": Type.PLANNING, "showing": Type.SHOWING});

class Specification {
  int? id;
  String? type;
  String? number;

  Specification({
    this.id,
    this.type,
    this.number,
  });

  factory Specification.fromRawJson(String str) =>
      Specification.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Specification.fromJson(Map<String, dynamic> json) => Specification(
        id: json["id"],
        type: json["type"],
        number: json["number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "number": number,
      };
}

class Tower {
  int? id;
  String? name;
  String? position;
  String? area;
  String? description;
  Classification? classification;
  List<Photo>? photos;
  List<Service>? service;

  Tower({
    this.id,
    this.name,
    this.position,
    this.area,
    this.description,
    this.classification,
    this.photos,
    this.service,
  });

  factory Tower.fromRawJson(String str) => Tower.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tower.fromJson(Map<String, dynamic> json) => Tower(
        id: json["id"],
        name: json["name"],
        position: json["position"],
        area: json["area"],
        description: json["description"],
        classification: json["classification"] == null
            ? null
            : Classification.fromJson(json["classification"]),
        photos: json["photos"] == null
            ? []
            : List<Photo>.from(json["photos"]!.map((x) => Photo.fromJson(x))),
        service: json["service"] == null
            ? []
            : List<Service>.from(
                json["service"]!.map((x) => Service.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "position": position,
        "area": area,
        "description": description,
        "classification": classification?.toJson(),
        "photos": photos == null
            ? []
            : List<dynamic>.from(photos!.map((x) => x.toJson())),
        "service": service == null
            ? []
            : List<dynamic>.from(service!.map((x) => x.toJson())),
      };
}

class Classification {
  int? id;
  String? type;

  Classification({
    this.id,
    this.type,
  });

  factory Classification.fromRawJson(String str) =>
      Classification.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Classification.fromJson(Map<String, dynamic> json) => Classification(
        id: json["id"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
      };
}

class Service {
  int? id;
  String? type;
  int? number;

  Service({
    this.id,
    this.type,
    this.number,
  });

  factory Service.fromRawJson(String str) => Service.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Service.fromJson(Map<String, dynamic> json) => Service(
        id: json["id"],
        type: json["type"],
        number: json["number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "number": number,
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
