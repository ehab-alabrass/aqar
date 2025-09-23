// // To parse this JSON data, do
// //
// //     final welcome = welcomeFromJson(jsonString);
//
// import 'dart:convert';
//
// MyPropertyModel welcomeFromJson(String str) => MyPropertyModel.fromJson(json.decode(str));
//
// String welcomeToJson(MyPropertyModel data) => json.encode(data.toJson());
//
// class MyPropertyModel {
//   bool status;
//   String errNum;
//   String msg;
//   WelcomeProperties properties;
//
//   MyPropertyModel({
//     required this.status,
//     required this.errNum,
//     required this.msg,
//     required this.properties,
//   });
//
//   factory MyPropertyModel.fromJson(Map<String, dynamic> json) => MyPropertyModel(
//     status: json["status"],
//     errNum: json["errNum"],
//     msg: json["msg"],
//     properties: WelcomeProperties.fromJson(json["properties"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "errNum": errNum,
//     "msg": msg,
//     "properties": properties.toJson(),
//   };
// }
//
// class WelcomeProperties {
//   TypePublication typePublication;
//   PropertiesProperties properties;
//
//   WelcomeProperties({
//     required this.typePublication,
//     required this.properties,
//   });
//
//   factory WelcomeProperties.fromJson(Map<String, dynamic> json) => WelcomeProperties(
//     typePublication: TypePublication.fromJson(json["type_publication"]),
//     properties: PropertiesProperties.fromJson(json["properties"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "type_publication": typePublication.toJson(),
//     "properties": properties.toJson(),
//   };
// }
//
// class PropertiesProperties {
//   List<UnavailableProperty> uncomplete;//متاح
//   List<UnavailableProperty> unavailableProperty;  //غير متاح
//   List<UnavailableProperty> complete; //تمت العملية مافي ولا اكشن
//   List<UnavailableProperty> unavailable;//
//
//   PropertiesProperties({
//     required this.uncomplete,
//     required this.unavailableProperty,
//     required this.complete,
//     required this.unavailable,
//   });
//
//   factory PropertiesProperties.fromJson(Map<String, dynamic> json) => PropertiesProperties(
//     uncomplete: List<UnavailableProperty>.from(json["uncomplete"].map((x) => UnavailableProperty.fromJson(x))),
//     unavailableProperty: List<UnavailableProperty>.from(json["unavailable_property"].map((x) => UnavailableProperty.fromJson(x))),
//     complete:List<UnavailableProperty>.from(json["unavailable"].map((x) => UnavailableProperty.fromJson(x))),
//     unavailable: List<UnavailableProperty>.from(json["complete"].map((x) => UnavailableProperty.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "uncomplete": List<dynamic>.from(uncomplete.map((x) => x)),
//     "unavailable_property": List<dynamic>.from(unavailableProperty.map((x) => x.toJson())),
//     "complete": List<dynamic>.from(complete.map((x) => x)),
//     "unavailable": List<dynamic>.from(unavailable.map((x) => x)),
//   };
// }
//
// class UnavailableProperty {
//   int id;
//   String serialNumber;
//   String workWay;
//   int area;
//   int price;
//   String position;
//   String description;
//   DateTime createdAt;
//   DateTime updatedAt;
//   int typeOwnerId;
//   int categoryRealEstateTypeId;
//   int typePublicationId;
//   int claddingLevelId;
//   int statusId;
//   UnavailablePropertyPivot pivot;
//   Address address;
//   List<dynamic> contact;
//   CategoryRealEstates categoryRealEstates;
//   List<PropertyImage> propertyImages;
//   CategoryRealEstates typeOwner;
//   CladdingLevel claddingLevel;
//   List<CategoryRealEstates> room;
//   List<CategoryRealEstates> direction;
//   List<CategoryRealEstates> serviceAndVirtues;
//   dynamic categoryType;
//
//   UnavailableProperty({
//     required this.id,
//     required this.serialNumber,
//     required this.workWay,
//     required this.area,
//     required this.price,
//     required this.position,
//     required this.description,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.typeOwnerId,
//     required this.categoryRealEstateTypeId,
//     required this.typePublicationId,
//     required this.claddingLevelId,
//     required this.statusId,
//     required this.pivot,
//     required this.address,
//     required this.contact,
//     required this.categoryRealEstates,
//     required this.propertyImages,
//     required this.typeOwner,
//     required this.claddingLevel,
//     required this.room,
//     required this.direction,
//     required this.serviceAndVirtues,
//     required this.categoryType,
//   });
//
//   factory UnavailableProperty.fromJson(Map<String, dynamic> json) => UnavailableProperty(
//     id: json["id"],
//     serialNumber: json["serial_number"],
//     workWay: json["work_way"],
//     area: json["area"],
//     price: json["price"],
//     position: json["position"],
//     description: json["description"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//     typeOwnerId: json["type_owner_id"],
//     categoryRealEstateTypeId: json["category_real_estate_type_id"],
//     typePublicationId: json["type_publication_id"],
//     claddingLevelId: json["cladding_level_id"],
//     statusId: json["status_id"],
//     pivot: UnavailablePropertyPivot.fromJson(json["pivot"]),
//     address: Address.fromJson(json["address"]),
//     contact: List<dynamic>.from(json["contact"].map((x) => x)),
//     categoryRealEstates: CategoryRealEstates.fromJson(json["category_real_estates"]),
//     propertyImages: List<PropertyImage>.from(json["property_images"].map((x) => PropertyImage.fromJson(x))),
//     typeOwner: CategoryRealEstates.fromJson(json["type_owner"]),
//     claddingLevel: CladdingLevel.fromJson(json["cladding_level"]),
//     room: List<CategoryRealEstates>.from(json["room"].map((x) => CategoryRealEstates.fromJson(x))),
//     direction: List<CategoryRealEstates>.from(json["direction"].map((x) => CategoryRealEstates.fromJson(x))),
//     serviceAndVirtues: List<CategoryRealEstates>.from(json["service_and_virtues"].map((x) => CategoryRealEstates.fromJson(x))),
//     categoryType: json["category_type"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "serial_number": serialNumber,
//     "work_way": workWay,
//     "area": area,
//     "price": price,
//     "position": position,
//     "description": description,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//     "type_owner_id": typeOwnerId,
//     "category_real_estate_type_id": categoryRealEstateTypeId,
//     "type_publication_id": typePublicationId,
//     "cladding_level_id": claddingLevelId,
//     "status_id": statusId,
//     "pivot": pivot.toJson(),
//     "address": address.toJson(),
//     "contact": List<dynamic>.from(contact.map((x) => x)),
//     "category_real_estates": categoryRealEstates.toJson(),
//     "property_images": List<dynamic>.from(propertyImages.map((x) => x.toJson())),
//     "type_owner": typeOwner.toJson(),
//     "cladding_level": claddingLevel.toJson(),
//     "room": List<dynamic>.from(room.map((x) => x.toJson())),
//     "direction": List<dynamic>.from(direction.map((x) => x.toJson())),
//     "service_and_virtues": List<dynamic>.from(serviceAndVirtues.map((x) => x.toJson())),
//     "category_type": categoryType,
//   };
// }
//
// class Address {
//   int id;
//   String addressableType;
//   int addressableId;
//   DateTime createdAt;
//   DateTime updatedAt;
//
//   Address({
//     required this.id,
//     required this.addressableType,
//     required this.addressableId,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory Address.fromJson(Map<String, dynamic> json) => Address(
//     id: json["id"],
//     addressableType: json["addressable_type"],
//     addressableId: json["addressable_id"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "addressable_type": addressableType,
//     "addressable_id": addressableId,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//   };
// }
//
// class CategoryRealEstates {
//   int id;
//   String type;
//   DateTime createdAt;
//   DateTime updatedAt;
//   int? categoryRealEstateId;
//   CategoryRealEstatesPivot? pivot;
//
//   CategoryRealEstates({
//     required this.id,
//     required this.type,
//     required this.createdAt,
//     required this.updatedAt,
//     this.categoryRealEstateId,
//     this.pivot,
//   });
//
//   factory CategoryRealEstates.fromJson(Map<String, dynamic> json) => CategoryRealEstates(
//     id: json["id"],
//     type: json["type"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//     categoryRealEstateId: json["category_real_estate_id"],
//     pivot: json["pivot"] == null ? null : CategoryRealEstatesPivot.fromJson(json["pivot"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "type": type,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//     "category_real_estate_id": categoryRealEstateId,
//     "pivot": pivot?.toJson(),
//   };
// }
//
// class CategoryRealEstatesPivot {
//   int propertyId;
//   int? directionId;
//   int? typeId;
//   int? numberOfRoom;
//   int? serviceAndVirtueId;
//
//   CategoryRealEstatesPivot({
//     required this.propertyId,
//     this.directionId,
//     this.typeId,
//     this.numberOfRoom,
//     this.serviceAndVirtueId,
//   });
//
//   factory CategoryRealEstatesPivot.fromJson(Map<String, dynamic> json) => CategoryRealEstatesPivot(
//     propertyId: json["property_id"],
//     directionId: json["direction_id"],
//     typeId: json["type_id"],
//     numberOfRoom: json["number_of_room"],
//     serviceAndVirtueId: json["serviceAndVirtue_id"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "property_id": propertyId,
//     "direction_id": directionId,
//     "type_id": typeId,
//     "number_of_room": numberOfRoom,
//     "serviceAndVirtue_id": serviceAndVirtueId,
//   };
// }
//
// class CladdingLevel {
//   int id;
//   String name;
//   String description;
//   DateTime createdAt;
//   DateTime updatedAt;
//
//   CladdingLevel({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory CladdingLevel.fromJson(Map<String, dynamic> json) => CladdingLevel(
//     id: json["id"],
//     name: json["name"],
//     description: json["description"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "name": name,
//     "description": description,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//   };
// }
//
// class UnavailablePropertyPivot {
//   int userId;
//   int propertyId;
//   int typePublicationId;
//   int statusId;
//   String serialNumber;
//   String description;
//
//   UnavailablePropertyPivot({
//     required this.userId,
//     required this.propertyId,
//     required this.typePublicationId,
//     required this.statusId,
//     required this.serialNumber,
//     required this.description,
//   });
//
//   factory UnavailablePropertyPivot.fromJson(Map<String, dynamic> json) => UnavailablePropertyPivot(
//     userId: json["user_id"],
//     propertyId: json["property_id"],
//     typePublicationId: json["type_publication_id"],
//     statusId: json["status_id"],
//     serialNumber: json["serial_number"],
//     description: json["description"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "user_id": userId,
//     "property_id": propertyId,
//     "type_publication_id": typePublicationId,
//     "status_id": statusId,
//     "serial_number": serialNumber,
//     "description": description,
//   };
// }
//
// class PropertyImage {
//   int id;
//   String url;
//   String imaginableType;
//   int imaginableId;
//   DateTime createdAt;
//   DateTime updatedAt;
//
//   PropertyImage({
//     required this.id,
//     required this.url,
//     required this.imaginableType,
//     required this.imaginableId,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory PropertyImage.fromJson(Map<String, dynamic> json) => PropertyImage(
//     id: json["id"],
//     url: json["url"],
//     imaginableType: json["imaginable_type"],
//     imaginableId: json["imaginable_id"],
//     createdAt: DateTime.parse(json["created_at"]),
//     updatedAt: DateTime.parse(json["updated_at"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "url": url,
//     "imaginable_type": imaginableType,
//     "imaginable_id": imaginableId,
//     "created_at": createdAt.toIso8601String(),
//     "updated_at": updatedAt.toIso8601String(),
//   };
// }
//
// class TypePublication {
//   int id;
//   String type;
//   String symbol;
//
//   TypePublication({
//     required this.id,
//     required this.type,
//     required this.symbol,
//   });
//
//   factory TypePublication.fromJson(Map<String, dynamic> json) => TypePublication(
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

// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

MyPropertyModel welcomeFromJson(String str) => MyPropertyModel.fromJson(json.decode(str));

String welcomeToJson(MyPropertyModel data) => json.encode(data.toJson());

class MyPropertyModel {
  bool status;
  String errNum;
  String msg;
  WelcomeProperties properties;

  MyPropertyModel({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.properties,
  });

  factory MyPropertyModel.fromJson(Map<String, dynamic> json) => MyPropertyModel(
    status: json["status"],
    errNum: json["errNum"],
    msg: json["msg"],
    properties: WelcomeProperties.fromJson(json["properties"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errNum": errNum,
    "msg": msg,
    "properties": properties.toJson(),
  };
}

class WelcomeProperties {
  TypePublication typePublication;
  PropertiesProperties properties;

  WelcomeProperties({
    required this.typePublication,
    required this.properties,
  });

  factory WelcomeProperties.fromJson(Map<String, dynamic> json) => WelcomeProperties(
    typePublication: TypePublication.fromJson(json["type_publication"]),
    properties: PropertiesProperties.fromJson(json["properties"]),
  );

  Map<String, dynamic> toJson() => {
    "type_publication": typePublication.toJson(),
    "properties": properties.toJson(),
  };
}

class PropertiesProperties {
  List<UnavailableProperty> uncomplete;
  List<UnavailableProperty> unavailableProperty;
  List<UnavailableProperty> complete;
  List<UnavailableProperty> unavailable;

  PropertiesProperties({
    required this.uncomplete,
    required this.unavailableProperty,
    required this.complete,
    required this.unavailable,
  });

  factory PropertiesProperties.fromJson(Map<String, dynamic> json) => PropertiesProperties(
    uncomplete:  List<UnavailableProperty>.from(json["uncomplete"].map((x) => UnavailableProperty.fromJson(x))),
    unavailableProperty: List<UnavailableProperty>.from(json["unavailable_property"].map((x) => UnavailableProperty.fromJson(x))),
    complete: List<UnavailableProperty>.from(json["complete"].map((x) => UnavailableProperty.fromJson(x))),
    unavailable: List<UnavailableProperty>.from(json["unavailable"].map((x) => UnavailableProperty.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "uncomplete": List<dynamic>.from(uncomplete.map((x) => x)),
    "unavailable_property": List<dynamic>.from(unavailableProperty.map((x) => x.toJson())),
    "complete": List<dynamic>.from(complete.map((x) => x)),
    "unavailable": List<dynamic>.from(unavailable.map((x) => x)),
  };
}

class UnavailableProperty {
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
  String workWay;

  UnavailableProperty({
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

  factory UnavailableProperty.fromJson(Map<String, dynamic> json) => UnavailableProperty(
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
  String type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    type: json["type"],
    value: Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "value": value.toJson(),
  };
}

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

class TypePublication {
  int id;
  String type;
  String symbol;

  TypePublication({
    required this.id,
    required this.type,
    required this.symbol,
  });

  factory TypePublication.fromJson(Map<String, dynamic> json) => TypePublication(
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
