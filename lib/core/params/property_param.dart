import 'package:aqar/core/params/photos_param.dart';
import 'package:aqar/core/utils/constatnts/validation_messages.dart';
import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../features/lujain/data_layer/models/myOrders/propertyOrders_model.dart';

class PropertyParam {
  int? claddingLevelId;
  int? typePublicationId;
  int? categoryRealEstateTypeId;
  int? typeOwnerId;
  String? price;
  String? area;
  double? latitude;
  double? longitude;
  List<Room> rooms;
  List<int> direction;
  int countLevel;
  String? description;
  List<int> serviceAndVirtues;
  int? regionId;
  int? governorateId;
  int? townId;
  int? rentalPeriod;

  PropertyParam(
    this.claddingLevelId,
    this.typePublicationId,
    this.categoryRealEstateTypeId,
    this.typeOwnerId,
    this.price,
    this.area,
    this.latitude,
    this.longitude,
    this.rooms,
    this.direction,
    this.countLevel,
    this.description,
    this.serviceAndVirtues,
    this.regionId,
    this.governorateId,
    this.townId,
    this.rentalPeriod,
  );

  void setGov(int id) {
    governorateId = id;
  }

  void setReg(int id) {
    regionId = id;
  }

  void setTown(int id) {
    townId = id;
  }

  factory PropertyParam.newProperty() {
    return PropertyParam(null, null, null, null, null, null, null, null, [], [],
        0, "لا يوجد وصف", [], null, null, null, null);
  }

  factory PropertyParam.newPropertyFromEntity(Acceptable property) {
    List<Room> rooms = [];
    for (int i = 0; i < property.property.room.length; i++) {
      rooms.add(Room(
          id: property.property.room[i].id,
          number: property.property.room[i].numberOfRoom));
    }
    List<int> dirs = [];
    for (int i = 0; i < property.property.direction.length; i++) {
      dirs.add(property.property.direction[i].id);
    }

    List<int> sv = [];
    for (int i = 0; i < property.property.serviceAndVirtues.length; i++) {
      sv.add(property.property.serviceAndVirtues[i].id);
    }
    return PropertyParam(
        property.property.claddingLevel.id,
        property.typePublication.id,
        property.property.categoryRealEstateType.id,
        property.property.typeOwner.id,
        property.property.price.toString(),
        property.property.area.toString(),
        null,
        null,
        rooms,
        dirs,
        0,
        property.property.description,
        sv,
        property.property.address[1].value.id,
        property.property.address[0].value.id,
        property.property.address[2].value.id,
        null);
  }

  String? priceValidator(String? price) {
    if (price == null || price.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }

    return null;
  }

  String? spaceValidator(String? space) {
    if (space == null || space.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }

    return null;
  }

  Future<FormData> toJson(
      List<XFile?> ownerPhotos, List<XFile?> propertyPhotos) async {
    final List<MultipartFile> oP =
        await PhotosParam(photos: ownerPhotos).photosMultipart();
    final List<MultipartFile> pP =
        await PhotosParam(photos: propertyPhotos).photosMultipart();

    List<dynamic> roomList = [];
    for (int i = 0; i < rooms.length; i++) {
      if (rooms[i].number != 0) {
        roomList.add(rooms[i].toJson());
      }
    }
    return FormData.fromMap({
      "owner_photos[]": oP,
      "property_photos[]": pP,
      "cladding_level_id": claddingLevelId,
      "type_publication_id": typePublicationId,
      "category_real_estate_type_id": categoryRealEstateTypeId,
      "type_owner_id": typeOwnerId,
      "price": price,
      "area": area,
      "position": "{\"latitude\": 40.7128, \"longitude\": -74.0060}",
      "room": roomList,
      "direction[]": direction,
      "count_level": countLevel,
      "description": description,
      "service_and_virtues[]": serviceAndVirtues,
      "region id": regionId,
      "governorate id": governorateId,
      "town id": townId,
      "rental_period[]": [rentalPeriod],
    });
  }

  PropertyParam copyWith(
      {int? claddingLevelId,
      int? typePublicationId,
      int? categoryRealEstateTypeId,
      int? typeOwnerId,
      String? price,
      String? area,
      double? latitude,
      double? longitude,
      List<Room>? rooms,
      List<int>? direction,
      int? countLevel,
      String? description,
      List<int>? serviceAndVirtues,
      int? regionId,
      int? governorateId,
      int? townId,
      int? rentalPeriod}) {
    return PropertyParam(
      claddingLevelId ?? this.claddingLevelId,
      typePublicationId ?? this.typePublicationId,
      categoryRealEstateTypeId ?? this.categoryRealEstateTypeId,
      typeOwnerId ?? this.typeOwnerId,
      price ?? this.price,
      area ?? this.area,
      latitude ?? this.latitude,
      longitude ?? this.longitude,
      rooms ?? this.rooms,
      direction ?? this.direction,
      countLevel ?? this.countLevel,
      description ?? this.description,
      serviceAndVirtues ?? this.serviceAndVirtues,
      regionId ?? this.regionId,
      governorateId ?? this.governorateId,
      townId ?? this.townId,
      rentalPeriod ?? this.rentalPeriod,
    );
  }
}

class Position {
  double latitude;
  double longitude;

  Position({
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {"latitude\"": latitude, "longitude\"": longitude};
  }
}

class Room {
  final int id;
  int number;

  Room({required this.id, required this.number});

  Map<String, dynamic> toJson() {
    return {"type_id": id, "number": number};
  }
}
