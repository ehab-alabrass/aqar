import '../../domian/entities/property_entity.dart';

class PropertyModel extends PropertyEntity{
  PropertyModel({required super.data});

  factory PropertyModel.fromJson(Map<String,dynamic> json){
    return PropertyModel(data: json['data']);
  }

}