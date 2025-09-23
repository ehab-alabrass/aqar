import 'dart:convert';

abstract class ProjectEntity {
  bool? status;
  String? errNum;
  String? msg;
  List<Project>? data;

  ProjectEntity({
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

class Project {
  int? id;
  String? name;
  String? area;
  String? position;
  String? description;
  List<Photo>? photo;
  List<Specification>? specification;
  List<Address>? address;
  int? towerCount;

  Project({
    this.id,
    this.name,
    this.area,
    this.position,
    this.description,
    this.photo,
    this.specification,
    this.address,
    this.towerCount,
  });

  factory Project.fromRawJson(String str) => Project.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Project.fromJson(Map<String, dynamic> json) => Project(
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
