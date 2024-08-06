import 'package:aqar/features/properties/domian/entities/config_entity.dart';

class ConfigModel extends ConfigEntity{
  ConfigModel({required super.status, required super.errNum, required super.msg});
factory ConfigModel.fromJson(Map<String,dynamic> json){



  return ConfigModel(
      status: json['status'],
      errNum: json['errNum'],
      msg:Msg.fromJson(json['msg'])
  );
}


}