import 'dart:convert';

abstract class FloorEntity {
  bool? status;
  String? errNum;
  String? msg;
  Data? data;

  FloorEntity({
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
  String? position;
  String? area;
  Description? description;
  List<Photo>? photos;
  List<Floor>? floors;

  Data({
    this.id,
    this.name,
    this.position,
    this.area,
    this.description,
    this.photos,
    this.floors,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        position: json["position"],
        area: json["area"],
        description: descriptionValues.map[json["description"]]!,
        photos: json["photos"] == null
            ? []
            : List<Photo>.from(json["photos"]!.map((x) => Photo.fromJson(x))),
        floors: json["floors"] == null
            ? []
            : List<Floor>.from(json["floors"]!.map((x) => Floor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "position": position,
        "area": area,
        "description": descriptionValues.reverse[description],
        "photos": photos == null
            ? []
            : List<dynamic>.from(photos!.map((x) => x.toJson())),
        "floors": floors == null
            ? []
            : List<dynamic>.from(floors!.map((x) => x.toJson())),
      };
}

enum Description { EMPTY }

final descriptionValues = EnumValues({" ": Description.EMPTY});

class Floor {
  int? id;
  int? towerId;
  int? floorNumber;
  int? numberOfFlat;
  Description? description;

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
        description: descriptionValues.map[json["description"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tower_id": towerId,
        "floor_number": floorNumber,
        "number_of_flat": numberOfFlat,
        "description": descriptionValues.reverse[description],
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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
