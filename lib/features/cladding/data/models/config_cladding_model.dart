import 'package:aqar/features/cladding/domain/entities/config_cladding_entity.dart';

class ConfigCladdingModel extends ConfigCladdingEntity {
  ConfigCladdingModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.data});

  factory ConfigCladdingModel.fromJson(Map<String, dynamic> json) {
    return ConfigCladdingModel(
      status: json['status'],
      errNum: json['errNum'],
      msg: json['msg'],
      data: Data.fromJson(json['data']),
    );
  }
}
