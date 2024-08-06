import 'package:aqar/core/utils/constatnts/validation_messages.dart';
import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class ServiceProviderParam{
final String ? name;
final String ? email;
final String ?category_service_id;
final String?descreption;
final String ?governorate_id;
final String ? mobile_number;

  ServiceProviderParam(this.name, this.email, this.category_service_id, this.descreption, this.governorate_id, this.mobile_number);
  factory ServiceProviderParam.newParam(){
    return ServiceProviderParam(null, null, null, "لايوجد وصف", null, null);
  }
Future<FormData> toJson(List<XFile> business,List<XFile> identyfie,)async{

  List<MultipartFile> businessList = [];
  for(int i = 0;i<business.length;i++){

    MultipartFile item = await MultipartFile.fromFile(business[i].path,filename:business[i].name );
    businessList.add(item);


  }

  List<MultipartFile> identyfieList = [];
  for(int i = 0;i<identyfie.length;i++){

    MultipartFile item = await MultipartFile.fromFile(identyfie[i].path,filename:identyfie[i].name );
    identyfieList.add(item);


  }
  return FormData.fromMap({
    'business':businessList,
    'identyfie':identyfieList,
    'name': name,
    'email': email,
    'category_service_id': category_service_id,
    'descreption': descreption,
    'governorate_id': governorate_id,
    'mobile_number': mobile_number

  });
}
String? emailValidator(String? email) {
    ////  عودة من أجل ==null
    if (email==null || email.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }
    if (!email.isValidEmail()) {
      return ValidationMessages.inValidEmail;
    }
    return null;
  }

String? phoneValidator(String ?phone){
    if(phone!.isEmpty){
      return "يجب ملئ الحقل";
    }

    if(!(phone.startsWith('93')||phone.startsWith('94')||phone.startsWith('95')||phone.startsWith('96')||phone.startsWith('98')||phone.startsWith('99'))){
      return "رقم غير صالح";

    }

    if(phone.isValidPhoneLingth())
      {
        return "رقم غير صالح";

      }
  }

String? nameValidator(String? name) {
    if (name!.isEmpty || name.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }
    if (name.isValidNameString()) {
      return ValidationMessages.inValidNAme;
    }
    if (name.isValidNameMaxLenght()) {
      return ValidationMessages.longName;
    }

    if (name.isValidNameMinLenght()) {
      return ValidationMessages.shortName;
    }

    return null;
  }



ServiceProviderParam copyWith({
   String ? name,
   String ? email,
   String ?category_service_id,
   String?descreption,
   String ?governorate_id,
   String ? mobile_number,
}){
  return ServiceProviderParam(
  name,
  email,
  category_service_id,
  descreption,
governorate_id,
mobile_number
);
}



}