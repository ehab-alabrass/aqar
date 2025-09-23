import 'package:aqar/core/utils/constatnts/validation_messages.dart';
import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class ServiceProviderParam {
  final String? name;
  final String? email;
  int? category_service_id;
  final String? descreption;
  int? governorate_id;
  final String? mobile_number;

  ServiceProviderParam(this.name, this.email, this.category_service_id,
      this.descreption, this.governorate_id, this.mobile_number);

  factory ServiceProviderParam.newParam(int? id) {
    return ServiceProviderParam(null, null, id, "لايوجد وصف", null, null);
  }

  setGov(int id) {
    this.governorate_id = id;
  }

  Future<FormData> toJson(
    List<XFile?> business,
    List<XFile?> identyfie,
  ) async {
    List<MultipartFile> businessList = [];
    for (int i = 0; i < business.length; i++) {
      if (business[i] != null) {
        MultipartFile item = await MultipartFile.fromFile(business[i]!.path,
            filename: business[i]!.name);
        businessList.add(item);
      }
    }

    List<MultipartFile> identyfieList = [];
    for (int i = 0; i < identyfie.length; i++) {
      if (identyfie[i] != null) {
        MultipartFile item = await MultipartFile.fromFile(identyfie[i]!.path,
            filename: identyfie[i]!.name);
        identyfieList.add(item);
      }
    }
    return FormData.fromMap({
      'business[]': businessList,
      'identyfie[]': identyfieList,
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
    if (email == null || email.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }
    if (!email.isValidEmail()) {
      return ValidationMessages.inValidEmail;
    }
    return null;
  }

  String? phoneValidator(String? phone) {
    if (phone!.isEmpty) {
      return "يجب ملئ الحقل";
    }

    if (!(phone.startsWith('093') ||
        phone.startsWith('094') ||
        phone.startsWith('095') ||
        phone.startsWith('096') ||
        phone.startsWith('098') ||
        phone.startsWith('099'))) {
      return "رقم غير صالح";
    }

    if (phone.isValidPhoneLingth()) {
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
    String? name,
    String? email,
    int? category_service_id,
    String? descreption,
    int? governorate_id,
    String? mobile_number,
  }) {
    return ServiceProviderParam(
        name ?? this.name,
        email ?? this.email,
        category_service_id ?? this.category_service_id,
        descreption ?? this.descreption,
        governorate_id ?? this.governorate_id,
        mobile_number ?? this.mobile_number);
  }
}
