import 'dart:developer';

abstract class ConfigEntity {
 final bool status;
 final String errNum;
 final Msg msg;

  ConfigEntity({
    required this.status,
    required this.errNum,
    required this.msg,
  });

}

class Msg {
  List<Status>? status;
  List<String>? workWay;
  List<Direction>? direction;
  List<RentalPeriod>? rentalPeriod;
  List<PublicationType>? publicationType;
  List<PublicationTypeProperty>? publicationTypeProperty;
  List<PublicationTypeService>? publicationTypeService;
  List<PublicationTypeRequest>? publicationTypeRequest;
  List<ServiceAndVirtues> ?serviceAndVirtues;
  List<OwnershipType>? ownershipType;
  List<CladdingLevel>? claddingLevel;
  List<RoomType> ?roomType;
  List<CategoryRealEstate>? categoryRealEstate;

  Msg({
    this.status,
    this.workWay,
    this.direction,
    this.rentalPeriod,
    this.publicationType,
    this.publicationTypeProperty,
    this.publicationTypeService,
    this.publicationTypeRequest,
    this.serviceAndVirtues,
    this.ownershipType,
    this.claddingLevel,
    this.roomType,
    this.categoryRealEstate,
  });
factory Msg.fromJson(Map<String,dynamic> json){
  List<Status> sta = json['Status'].map<Status>((st) {
    return Status.fromJson(st);
  }).toList();
  List<Direction> dir = json['direction'].map<Direction>((item) {
    return Direction.fromJson(item);
  }).toList();
  List<RentalPeriod> rp = json['rentalPeriod'].map<RentalPeriod>((item) {
    return RentalPeriod.fromJson(item);
  }).toList();
  List<PublicationType> pt = json['publicationType'].map<PublicationType>((st) {
    return PublicationType.fromJson(st);
  }).toList();
  List<PublicationTypeProperty> ptp = json['publicationType_property'].map<PublicationTypeProperty>((item) {
    return PublicationTypeProperty.fromJson(item);
  }).toList();
  List<PublicationTypeService> pts = json['publicationType_service'].map<PublicationTypeService>((item) {
    return PublicationTypeService.fromJson(item);
  }).toList();
  List<PublicationTypeRequest> ptr = json['publicationType_request'].map<PublicationTypeRequest>((st) {
    return PublicationTypeRequest.fromJson(st);
  }).toList();
  List<ServiceAndVirtues> sv = json['serviceAndVirtues'].map<ServiceAndVirtues>((item) {
    return ServiceAndVirtues.fromJson(item);
  }).toList();
  List<OwnershipType> ost = json['ownershipType'].map<OwnershipType>((item) {
    return OwnershipType.fromJson(item);
  }).toList();
  List<CladdingLevel> cl = json['claddingLevel'].map<CladdingLevel>((item) {
    return CladdingLevel.fromJson(item);
  }).toList();
  List<RoomType> roomtypes = json['roomType'].map<RoomType>((item) {
    return RoomType.fromJson(item);
  }).toList();
  List<CategoryRealEstate> cre = json['CategoryRealEstate'].map<CategoryRealEstate>((item) {
    return CategoryRealEstate.fromJson(item);
  }).toList();

  final List<String> work = [];
  for(int i =0 ; i<json['workWay'].length;i++){
    work.add(json['workWay'][i]);
  }
return Msg(

  status: sta,
  workWay: work,
  direction: dir,
  roomType: roomtypes,
  rentalPeriod: rp,
  categoryRealEstate:cre ,
  claddingLevel: cl,
  ownershipType: ost,
  publicationType: pt,
  publicationTypeProperty:ptp ,
  publicationTypeRequest: ptr,
  publicationTypeService: pts,
  serviceAndVirtues: sv,

);

}

}
class RoomType{
  int ?id;
  String ?type;

  RoomType({
    this.id,
    this.type,
  });

  factory RoomType.fromJson(Map<String,dynamic> json){
    return RoomType(
      id:json['id'],
      type:json['type'],
    );
  }
}
class OwnershipType{
  int ?id;
  String ?type;

  OwnershipType({
    this.id,
    this.type,
  });

  factory OwnershipType.fromJson(Map<String,dynamic> json){
    return OwnershipType(
      id:json['id'],
      type:json['type'],
    );
  }
}
class ServiceAndVirtues{
  int ?id;
  String ?type;

  ServiceAndVirtues({
    this.id,
    this.type,
  });

  factory ServiceAndVirtues.fromJson(Map<String,dynamic> json){
    return ServiceAndVirtues(
      id:json['id'],
      type:json['type'],
    );
  }
}
class CategoryRealEstate {
  int ?id;
  String? type;
  List<Has>? has;

  CategoryRealEstate({
    this.id,
    this.type,
    this.has,
  });

  factory CategoryRealEstate.fromJson(Map<String,dynamic> json){
    List<Has> has = json['has'].map<Has>((has) {
      return Has.fromJson(has);
    }).toList();
    return CategoryRealEstate(
      id: json['id'],
      type: json['type'],
      has: has,
    );
  }

}

class Direction {
  int ?id;
  String ?type;

  Direction({
    this.id,
    this.type,
  });

  factory Direction.fromJson(Map<String,dynamic> json){
    return Direction(
    id:json['id'],
        type:json['type'],
    );
  }

}

class CladdingLevel {
  int ?id;
  String ?name;
  String ?description;

  CladdingLevel({
    this.id,
    this.name,
    this.description,
  });

  factory CladdingLevel.fromJson(Map<String,dynamic> json){
    return CladdingLevel(
      id: json['id'],
      name: json['name'],
      description: json['description']
    );
  }

}

class PublicationType {
  int ?id;
  String? type;
  String ?symbol;

PublicationType({
    this.id,
  this.type,
  this.symbol
});
factory PublicationType.fromJson(Map<String,dynamic> json){
  return PublicationType(
    id: json['id'],
    type: json['type'],
    symbol: json['symbol']
  );
}
}

class PublicationTypeProperty{
  int ?id;
  String? type;
  String ?symbol;

  PublicationTypeProperty({this.id,this.type,this.symbol});
  factory PublicationTypeProperty.fromJson(Map<String,dynamic> json){
    return PublicationTypeProperty(
        id: json['id'],
        type: json['type'],
        symbol: json['symbol']
    );
  }
}

class PublicationTypeService{
  int ?id;
  String? type;
  String ?symbol;

  PublicationTypeService({this.id,this.type,this.symbol});
  factory PublicationTypeService.fromJson(Map<String,dynamic> json){
    return PublicationTypeService(
        id: json['id'],
        type: json['type'],
        symbol: json['symbol']
    );
  }
}
class PublicationTypeRequest{
  int ?id;
  String? type;
  String ?symbol;

  PublicationTypeRequest({this.id,this.type,this.symbol});

  factory PublicationTypeRequest.fromJson(Map<String,dynamic> json){
    return PublicationTypeRequest(
        id: json['id'],
        type: json['type'],
        symbol: json['symbol']
    );
  }
}


class RentalPeriod {
  int ?id;
  String ?period;

  RentalPeriod({
    this.id,
    this.period,
  });

  factory RentalPeriod.fromJson(Map<String,dynamic> json){
    return RentalPeriod(
      id: json['id'],
      period: json['period']
    );
  }

}

class Status {
  int ?id;
  String ?type;
  String? category;

  Status({
    this.id,
    this.type,
    this.category,
  });

  factory Status.fromJson(Map<String,dynamic> json){
    return Status(
    id: json['id'],
  type: json['type'],
  category: json['category']
    );
  }

}

class Has{
  int?id;
  String ?type;
  Has({this.id,this.type});

  factory Has.fromJson(Map<String,dynamic> json ){
    return Has(
      id: json['id'],
      type: json['type']
    );
  }


}