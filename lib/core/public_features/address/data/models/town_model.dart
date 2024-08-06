import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';

class TownModel extends TownEntity{
  TownModel({required super.status, required super.errNum, required super.msg, required super.towns});


  factory TownModel.fromJson(Map<String,dynamic> json){
    final List<Town>  towns = json['Towns' ].map<Town>((item){
      return Town.fromJson(item);
    }).toList();
    return TownModel(
        status: json['status'],
        errNum: json['errNum'],
      msg: json['msg'],
      towns: towns
    );
  }

}