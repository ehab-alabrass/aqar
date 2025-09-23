// To parse this JSON data, do
//
//     final empty = emptyFromJson(jsonString);

import 'dart:convert';

profileInfoModel emptyFromJson(String str) =>
    profileInfoModel.fromJson(json.decode(str));

String emptyToJson(profileInfoModel data) => json.encode(data.toJson());

class profileInfoModel {
  bool? status;
  String? errNum;
  String? msg;
  User? user;

  profileInfoModel({
    this.status,
    this.errNum,
    this.msg,
    this.user,
  });

  factory profileInfoModel.fromJson(Map<String, dynamic> json) =>
      profileInfoModel(
        status: json["status"],
        errNum: json["errNum"],
        msg: json["msg"],
        user: json["User"] == null ? null : User.fromJson(json["User"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errNum": errNum,
        "msg": msg,
        "User": user?.toJson(),
      };
}

class User {
  int? id;
  String? firstName;
  String? fatherName;
  String? lastName;
  DateTime? birthDate;
  String? phone;
  String? email;
  ImageProfile? imageProfile;
  List<Address>? address;
  List<Role>? role;
  List<String>? permissions;
  List<MyRequestsAccepted>? myRequestsAccepted;
  MyServices? myServices;

  User({
    this.id,
    this.firstName,
    this.fatherName,
    this.lastName,
    this.birthDate,
    this.phone,
    this.email,
    this.imageProfile,
    this.address,
    this.role,
    this.permissions,
    this.myRequestsAccepted,
    this.myServices,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        firstName: json["first_name"],
        fatherName: json["father_name"],
        lastName: json["last_name"],
        birthDate: json["birth_date"] == null
            ? null
            : DateTime.parse(json["birth_date"]),
        phone: json["phone"],
        email: json["email"],
        imageProfile: json["image_profile"] == null
            ? null
            : ImageProfile.fromJson(json["image_profile"]),
        address: json["address"] == null
            ? []
            : List<Address>.from(
                json["address"]!.map((x) => Address.fromJson(x))),
        role: json["role"] == null
            ? []
            : List<Role>.from(json["role"]!.map((x) => Role.fromJson(x))),
        permissions: json["permissions"] == null
            ? []
            : List<String>.from(json["permissions"]!.map((x) => x)),
        myRequestsAccepted: json["my_requests_accepted"] == null
            ? []
            : List<MyRequestsAccepted>.from(json["my_requests_accepted"]!
                .map((x) => MyRequestsAccepted.fromJson(x))),
        myServices: json["my_services"] == null
            ? null
            : MyServices.fromJson(json["my_services"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "father_name": fatherName,
        "last_name": lastName,
        "birth_date":
            "${birthDate!.year.toString().padLeft(4, '0')}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}",
        "phone": phone,
        "email": email,
        "image_profile": imageProfile?.toJson(),
        "address": address == null
            ? []
            : List<dynamic>.from(address!.map((x) => x.toJson())),
        "role": role == null
            ? []
            : List<dynamic>.from(role!.map((x) => x.toJson())),
        "permissions": permissions == null
            ? []
            : List<dynamic>.from(permissions!.map((x) => x)),
        "my_requests_accepted": myRequestsAccepted == null
            ? []
            : List<dynamic>.from(myRequestsAccepted!.map((x) => x.toJson())),
        "my_services": myServices?.toJson(),
      };
}

class Address {
  AddressType? type;
  Role? value;

  Address({
    this.type,
    this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        type: addressTypeValues.map[json["type"]]!,
        value: json["value"] == null ? null : Role.fromJson(json["value"]),
      );

  Map<String, dynamic> toJson() => {
        "type": addressTypeValues.reverse[type],
        "value": value?.toJson(),
      };
}

enum AddressType { GOVERNORATE, REGION, TOWN }

final addressTypeValues = EnumValues({
  "governorate": AddressType.GOVERNORATE,
  "region": AddressType.REGION,
  "town": AddressType.TOWN
});

class Role {
  int? id;
  String? name;

  Role({
    this.id,
    this.name,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class ImageProfile {
  int? id;
  String? url;

  ImageProfile({
    this.id,
    this.url,
  });

  factory ImageProfile.fromJson(Map<String, dynamic> json) => ImageProfile(
        id: json["id"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "url": url,
      };
}

class MyRequestsAccepted {
  int? id;
  String? serialNumber;
  Status? status;
  String? acceptDate;
  TypePublication? typePublication;
  List<dynamic>? replay;
  Property? property;

  MyRequestsAccepted({
    this.id,
    this.serialNumber,
    this.status,
    this.acceptDate,
    this.typePublication,
    this.replay,
    this.property,
  });

  factory MyRequestsAccepted.fromJson(Map<String, dynamic> json) =>
      MyRequestsAccepted(
        id: json["id"],
        serialNumber: json["serial_number"],
        status: statusValues.map[json["status"]]!,
        acceptDate: json["accept_date"],
        typePublication: json["type_publication"] == null
            ? null
            : TypePublication.fromJson(json["type_publication"]),
        replay: json["replay"] == null
            ? []
            : List<dynamic>.from(json["replay"]!.map((x) => x)),
        property: json["property"] == null
            ? null
            : Property.fromJson(json["property"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "serial_number": serialNumber,
        "status": statusValues.reverse[status],
        "accept_date": acceptDate,
        "type_publication": typePublication?.toJson(),
        "replay":
            replay == null ? [] : List<dynamic>.from(replay!.map((x) => x)),
        "property": property?.toJson(),
      };
}

class Property {
  int? id;
  String? serialNumber;
  int? area;
  int? price;
  Position? position;
  String? description;
  DateTime? createdAt;
  dynamic countLevel;
  List<Address>? address;
  CategoryRealEstateType? typeOwner;
  CategoryRealEstateType? categoryRealEstateType;
  CladdingLevel? claddingLevel;
  List<Room>? room;
  List<CategoryRealEstateType>? serviceAndVirtues;
  List<ImageProfile>? propertyImages;
  List<CategoryRealEstateType>? direction;
  Contact? contact;
  WorkWay? workWay;

  Property({
    this.id,
    this.serialNumber,
    this.area,
    this.price,
    this.position,
    this.description,
    this.createdAt,
    this.countLevel,
    this.address,
    this.typeOwner,
    this.categoryRealEstateType,
    this.claddingLevel,
    this.room,
    this.serviceAndVirtues,
    this.propertyImages,
    this.direction,
    this.contact,
    this.workWay,
  });

  factory Property.fromJson(Map<String, dynamic> json) => Property(
        id: json["id"],
        serialNumber: json["serial_number"],
        area: json["area"],
        price: json["price"],
        position: positionValues.map[json["position"]]!,
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        countLevel: json["count_level"],
        address: json["address"] == null
            ? []
            : List<Address>.from(
                json["address"]!.map((x) => Address.fromJson(x))),
        typeOwner: json["type_owner"] == null
            ? null
            : CategoryRealEstateType.fromJson(json["type_owner"]),
        categoryRealEstateType: json["category_real_estate_type"] == null
            ? null
            : CategoryRealEstateType.fromJson(
                json["category_real_estate_type"]),
        claddingLevel: json["cladding_level"] == null
            ? null
            : CladdingLevel.fromJson(json["cladding_level"]),
        room: json["room"] == null
            ? []
            : List<Room>.from(json["room"]!.map((x) => Room.fromJson(x))),
        serviceAndVirtues: json["service_and_virtues"] == null
            ? []
            : List<CategoryRealEstateType>.from(json["service_and_virtues"]!
                .map((x) => CategoryRealEstateType.fromJson(x))),
        propertyImages: json["property_images"] == null
            ? []
            : List<ImageProfile>.from(
                json["property_images"]!.map((x) => ImageProfile.fromJson(x))),
        direction: json["direction"] == null
            ? []
            : List<CategoryRealEstateType>.from(json["direction"]!
                .map((x) => CategoryRealEstateType.fromJson(x))),
        contact:
            json["contact"] == null ? null : Contact.fromJson(json["contact"]),
        workWay: workWayValues.map[json["work_way"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "serial_number": serialNumber,
        "area": area,
        "price": price,
        "position": positionValues.reverse[position],
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "count_level": countLevel,
        "address": address == null
            ? []
            : List<dynamic>.from(address!.map((x) => x.toJson())),
        "type_owner": typeOwner?.toJson(),
        "category_real_estate_type": categoryRealEstateType?.toJson(),
        "cladding_level": claddingLevel?.toJson(),
        "room": room == null
            ? []
            : List<dynamic>.from(room!.map((x) => x.toJson())),
        "service_and_virtues": serviceAndVirtues == null
            ? []
            : List<dynamic>.from(serviceAndVirtues!.map((x) => x.toJson())),
        "property_images": propertyImages == null
            ? []
            : List<dynamic>.from(propertyImages!.map((x) => x.toJson())),
        "direction": direction == null
            ? []
            : List<dynamic>.from(direction!.map((x) => x.toJson())),
        "contact": contact?.toJson(),
        "work_way": workWayValues.reverse[workWay],
      };
}

class CategoryRealEstateType {
  int? id;
  String? type;

  CategoryRealEstateType({
    this.id,
    this.type,
  });

  factory CategoryRealEstateType.fromJson(Map<String, dynamic> json) =>
      CategoryRealEstateType(
        id: json["id"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
      };
}

class CladdingLevel {
  int? id;
  Name? name;
  Description? description;

  CladdingLevel({
    this.id,
    this.name,
    this.description,
  });

  factory CladdingLevel.fromJson(Map<String, dynamic> json) => CladdingLevel(
        id: json["id"],
        name: nameValues.map[json["name"]]!,
        description: descriptionValues.map[json["description"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": nameValues.reverse[name],
        "description": descriptionValues.reverse[description],
      };
}

enum Description { EMPTY }

final descriptionValues = EnumValues({" ": Description.EMPTY});

enum Name { EMPTY, NAME, PURPLE }

final nameValues = EnumValues(
    {"دبلوكس": Name.EMPTY, "عادي": Name.NAME, "سوبر ديلوكس": Name.PURPLE});

class Contact {
  ContactType? type;
  String? identifier;

  Contact({
    this.type,
    this.identifier,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        type: contactTypeValues.map[json["type"]]!,
        identifier: json["identifier"],
      );

  Map<String, dynamic> toJson() => {
        "type": contactTypeValues.reverse[type],
        "identifier": identifier,
      };
}

enum ContactType { PHONE }

final contactTypeValues = EnumValues({"phone": ContactType.PHONE});

enum Position { LATITUDE_407128_LONGITUDE_740060 }

final positionValues = EnumValues({
  "{\"latitude\": 40.7128, \"longitude\": -74.0060}":
      Position.LATITUDE_407128_LONGITUDE_740060
});

class Room {
  int? id;
  RoomType? type;
  int? numberOfRoom;

  Room({
    this.id,
    this.type,
    this.numberOfRoom,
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

enum RoomType { EMPTY, FLUFFY, PURPLE, TENTACLED, TYPE }

final roomTypeValues = EnumValues({
  "معيشة": RoomType.EMPTY,
  "مطبخ": RoomType.FLUFFY,
  "نوم": RoomType.PURPLE,
  "صالون": RoomType.TENTACLED,
  "حمام": RoomType.TYPE
});

enum WorkWay { EMPTY, WORK_WAY }

final workWayValues =
    EnumValues({"مكتب": WorkWay.EMPTY, "مباشر": WorkWay.WORK_WAY});

enum Status { EMPTY, STATUS }

final statusValues =
    EnumValues({"مقبول": Status.EMPTY, "انتظار": Status.STATUS});

class TypePublication {
  int? id;
  String? type;
  String? symbol;

  TypePublication({
    this.id,
    this.type,
    this.symbol,
  });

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

class MyServices {
  List<Available>? available;
  List<Available>? unavailable;

  MyServices({
    this.available,
    this.unavailable,
  });

  factory MyServices.fromJson(Map<String, dynamic> json) => MyServices(
        available: json["available"] == null
            ? []
            : List<Available>.from(
                json["available"]!.map((x) => Available.fromJson(x))),
        unavailable: json["unavailable"] == null
            ? []
            : List<Available>.from(
                json["unavailable"]!.map((x) => Available.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "available": available == null
            ? []
            : List<dynamic>.from(available!.map((x) => x.toJson())),
        "unavailable": unavailable == null
            ? []
            : List<dynamic>.from(unavailable!.map((x) => x.toJson())),
      };
}

class Available {
  int? id;
  String? name;
  String? email;
  CategoryRealEstateType? status;
  DateTime? acceptDate;
  CategoryService? categoryService;
  List<ContactInformation>? contactInformation;
  List<Address>? address;
  List<ImageProfile>? business;
  List<ImageProfile>? identyfiePaper;

  Available({
    this.id,
    this.name,
    this.email,
    this.status,
    this.acceptDate,
    this.categoryService,
    this.contactInformation,
    this.address,
    this.business,
    this.identyfiePaper,
  });

  factory Available.fromJson(Map<String, dynamic> json) => Available(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        status: json["status"] == null
            ? null
            : CategoryRealEstateType.fromJson(json["status"]),
        acceptDate: json["accept_date"] == null
            ? null
            : DateTime.parse(json["accept_date"]),
        categoryService: json["category_service"] == null
            ? null
            : CategoryService.fromJson(json["category_service"]),
        contactInformation: json["contact_information"] == null
            ? []
            : List<ContactInformation>.from(json["contact_information"]!
                .map((x) => ContactInformation.fromJson(x))),
        address: json["address"] == null
            ? []
            : List<Address>.from(
                json["address"]!.map((x) => Address.fromJson(x))),
        business: json["business"] == null
            ? []
            : List<ImageProfile>.from(
                json["business"]!.map((x) => ImageProfile.fromJson(x))),
        identyfiePaper: json["Identyfie_paper"] == null
            ? []
            : List<ImageProfile>.from(
                json["Identyfie_paper"]!.map((x) => ImageProfile.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "status": status?.toJson(),
        "accept_date":
            "${acceptDate!.year.toString().padLeft(4, '0')}-${acceptDate!.month.toString().padLeft(2, '0')}-${acceptDate!.day.toString().padLeft(2, '0')}",
        "category_service": categoryService?.toJson(),
        "contact_information": contactInformation == null
            ? []
            : List<dynamic>.from(contactInformation!.map((x) => x.toJson())),
        "address": address == null
            ? []
            : List<dynamic>.from(address!.map((x) => x.toJson())),
        "business": business == null
            ? []
            : List<dynamic>.from(business!.map((x) => x.toJson())),
        "Identyfie_paper": identyfiePaper == null
            ? []
            : List<dynamic>.from(identyfiePaper!.map((x) => x.toJson())),
      };
}

class CategoryService {
  int? id;
  String? name;
  String? icon;
  int? isReqIdDocs;

  CategoryService({
    this.id,
    this.name,
    this.icon,
    this.isReqIdDocs,
  });

  factory CategoryService.fromJson(Map<String, dynamic> json) =>
      CategoryService(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
        isReqIdDocs: json["is_req_id_docs"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "icon": icon,
        "is_req_id_docs": isReqIdDocs,
      };
}

class ContactInformation {
  String? mobileNumber;

  ContactInformation({
    this.mobileNumber,
  });

  factory ContactInformation.fromJson(Map<String, dynamic> json) =>
      ContactInformation(
        mobileNumber: json["mobile_number"],
      );

  Map<String, dynamic> toJson() => {
        "mobile_number": mobileNumber,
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
