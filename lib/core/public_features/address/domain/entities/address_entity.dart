import 'package:aqar/features/properties/domian/entities/property_entity.dart';

class AddressEntity {
  bool status;
  String errNum;
  String msg;
  List<AllAddress> allAddress;

  AddressEntity({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.allAddress,
  });


}

class AllAddress {
  int id;
  String name;
  List<Region> regions;

  AllAddress({
    required this.id,
    required this.name,
    required this.regions,
  });

  factory AllAddress.fromJson(Map<String,dynamic> json){
    List<Region> regionss = json['towns'].map<Region>((item){
      return Region.fromJson(item);
    }).toList();
    return AllAddress(
        id: json['id'],
        name: json['name'],
        regions: regionss
    );
  }

}

class Region {
  int id;
  String name;
  int governorateId;
  List<Town> towns;

  Region({
    required this.id,
    required this.name,
    required this.governorateId,
    required this.towns,
  });
  factory Region.fromJson(Map<String,dynamic> json){
    List<Town> townss = json['towns'].map<Town>((item){
      return Town.fromJson(item);
    }).toList();
    return Region(
        id: json['id'],
        name: json['name'],
        governorateId: json['governorate_id'],
      towns:townss,
    );
  }
}

class Town {
  int id;
  String name;
  int regionId;

  Town({
    required this.id,
    required this.name,
    required this.regionId,
  });
  factory Town.fromJson(Map<String,dynamic> json){
    return Town(
        id: json['id'],
        name: json['name'],
        regionId: json['region_id'],
    );
  }
}
