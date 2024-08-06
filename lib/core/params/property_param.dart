import 'package:dio/dio.dart';
class PropertyParam {
  int ?claddingLevelId;
  int ?typePublicationId;
  int ?categoryRealEstateTypeId;
  int ?typeOwnerId;
  int ?price;
  int ?area;
  Position? position;
  List<Room>? rooms;
  List<int> ?direction;
  int ?countLevel;
  String ?description;
  List<int>? serviceAndVirtues;
  int? regionId;
  int ?governorateId;
  int ?townId;

  PropertyParam({
    this.claddingLevelId,
    this.typePublicationId,
    this.categoryRealEstateTypeId,
    this.typeOwnerId,
    this.price,
    this.area,
    this.position,
    this.rooms,
    this.direction,
    this.countLevel,
    this.description,
    this.serviceAndVirtues,
    this.regionId,
    this.governorateId,
    this.townId,
  }) ;

  FormData toJson(List<MultipartFile> ownerPhotos,List<MultipartFile> propertyPhotos){
    List<dynamic> roomList = [];
    for(int i = 0 ; i<rooms!.length;i++){
      roomList.add(rooms![i].toJson());
    }
    return FormData.fromMap({
      "owner_photos":ownerPhotos,
      "property_photos":propertyPhotos,
      "cladding_level_id": claddingLevelId,
      "type_publication_id": typePublicationId,
      "category_real_estate_type_id": categoryRealEstateTypeId,
      "type_owner_id": typeOwnerId,
      "price": price,
      "area": area,
      "position":position!.toJson(),
      "room": roomList,
      "direction": direction,
      "count_level": countLevel,
      "description": description,
      "service_and_virtues": serviceAndVirtues,
      "region id": regionId,
      "governorate id": governorateId,
      "town id": townId
    });
  }

}

class Position {
  double latitude;
  double longitude;

  Position({
    required this.latitude,
    required this.longitude,
  });
  Map<String,dynamic> toJson(){
    return {
      "latitude":latitude,
      "longitude":longitude
    };
  }
}
class Room{
 final int id;
 final int number;

  Room({required this.id, required this.number});

  Map<String,dynamic> toJson(){
    return {
      "type_id":id,
      "number":number
    };
  }
}