import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';

class GovernorateModel extends GovernorateEntity{
  GovernorateModel( {required super.status, required super.errNum, required super.msg, required super.governorates});
  factory GovernorateModel.fromJson(Map<String,dynamic> json){
    final List<Governorate>  govs = json['Governorates' ].map<Governorate>((item){
      return Governorate.fromJson(item);
    }).toList();
    return GovernorateModel(
        status: json['status'],
        errNum: json['errNum'],
      msg: json['msg'],
      governorates: govs
    );
  }

}