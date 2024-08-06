import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';

class RegionModel extends RegionEntity{
  RegionModel({required super.status, required super.errNum, required super.msg, required super.regions});



  factory RegionModel.fromJson(Map<String,dynamic> json){
    final List<Region>  regs = json['Regions' ].map<Region>((item){
      return Region.fromJson(item);
    }).toList();
    return RegionModel(
        status: json['status'],
        errNum: json['errNum'],
        msg: json['msg'],
      regions:  regs

    );
  }

}