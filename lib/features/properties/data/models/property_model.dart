import 'dart:developer';

import '../../domian/entities/property_entity.dart';

class PropertyModel extends PropertyEntity {
  PropertyModel({required super.data, required super.links});

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    // log("loggggg : ${json['data'][0].toString()}");
    List<Datum> ddddd = json['data'].map<Datum>((item) {
      return Datum.fromJson(item);
    }).toList();
    return PropertyModel(
        data: ddddd,
        links: json['links'] != null ? Links.fromJson(json['links']) : null);
  }
}
