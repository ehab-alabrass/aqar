import 'package:aqar/core/public_features/address/domain/entities/address_entity.dart';

class AddressModel extends AddressEntity{
  AddressModel({required super.status, required super.errNum, required super.msg, required super.allAddress});

  factory AddressModel.fromJson(Map<String,dynamic> json){
    List<AllAddress> adresses = json['all_address'].map<AllAddress>((item){
      return AllAddress.fromJson(item);
    }).toList();
    return AddressModel(
        status: json['status'],
        errNum: json['errNum'],
        msg: json['msg'],
        allAddress: adresses
    );
  }

}