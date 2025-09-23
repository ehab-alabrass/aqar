import 'dart:developer';

import 'package:aqar/core/utils/constatnts/validation_messages.dart';
import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:aqar/features/profile/domain/entities/user_entity.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:aqar/main.dart';

import 'package:intl/intl.dart';

class UserParam {
  final String? first_name;
  final String? father_name;
  final String? last_name;
  final DateTime? birth_date;
  final String? phone;
  final String? nationality_id;
  final String? email;
  final String? password;
  final String? confirmPassword;
  int? regionId;
  int? townId;
  int? governorateId;
  final String? code1;
  final String? code2;
  final String? code3;
  final String? code4;

/////constructor/////////////
  UserParam(
      this.first_name,
      this.father_name,
      this.last_name,
      this.birth_date,
      this.phone,
      this.nationality_id,
      this.email,
      this.password,
      this.confirmPassword,
      this.regionId,
      this.townId,
      this.governorateId,
      this.code1,
      this.code2,
      this.code3,
      this.code4);

  static const _18_Years = Duration(days: 18 * 365);

  ////////////factory/////////////////////////////
  factory UserParam.newUser() {
    return UserParam(null, null, null, DateTime.now().subtract(_18_Years), null,
        null, null, null, null, null, null, null, null, null, null, null);
  }

  factory UserParam.newUserFromEntity(UserEntity entity) {
    DateTime parseDate =
        DateFormat("yyyy-MM-dd", 'en').parse(entity.user.birthDate);
    return UserParam(
        entity.user.firstName,
        entity.user.fatherName,
        entity.user.lastName,
        parseDate,
        entity.user.phone,
        null,
        entity.user.email,
        null,
        null,
        entity.user.address[1].value.id,
        entity.user.address[2].value.id,
        entity.user.address[0].value.id,
        null,
        null,
        null,
        null);
  }

  factory UserParam.newUserForResetPassword(String email) {
    return UserParam(null, null, null, DateTime.now().subtract(_18_Years), null,
        null, null, null, null, null, null, null, null, null, null, null);
  }

  void setGovId(int id) {
    governorateId = id;
  }

  void setRegId(int id) {
    regionId = id;
  }

  void setTownId(int id) {
    townId = id;
  }

  //////to json ////////////////////////////////
  Map<String, dynamic> toJsonUpdate() {
    return {
      'first_name': first_name,
      'father_name': father_name,
      'last_name': last_name,
      'birth_date':
          DateFormat('yyyy-MM-dd', 'en').format(birth_date!).toString(),
      'phone': phone,
      'governorate_id': governorateId,
      'region_id': regionId,
      'town_id': townId,
      'email': email,
    };
  }

  Future<FormData> toJsonRegister(XFile? imageProfile) async {
    MultipartFile? file;
    if (imageProfile != null) {
      file = await MultipartFile.fromFile(imageProfile.path,
          filename: imageProfile.name);
      return FormData.fromMap({
        'first_name': first_name,
        'image_profile': file,
        'father_name': father_name,
        'last_name': last_name,
        'birth_date': DateFormat('yyyy/MM/dd').format(birth_date!).toString(),
        'phone': phone,
        'governorate_id': governorateId,
        'region_id': regionId,
        'town_id': townId,
        'email': email,
        'password': password,
        'password_confirmation': confirmPassword
      });
    }

    return FormData.fromMap({
      'first_name': first_name,
      'father_name': father_name,
      'last_name': last_name,
      'birth_date': birth_date,
      'phone': phone,
      'governorate_id': governorateId,
      'region_id': regionId,
      'town_id': townId,
      'email': email,
      'password': password,
      'password_confirmation': confirmPassword
    });
  }

  Map<String, dynamic> toJsonLogin() {
    log("$email$password");
    return {"email": email, "password": password, "device_token": "$fcMToken"};
  }

  Map<String, dynamic> toJsonVerifyEmail() {
    return {
      "email": email,
      "code": "$code1$code2$code3$code4",
      "device_token": "iouu"
    };
  }

  Map<String, dynamic> toJsonReSendCode() {
    return {
      "email": email,
    };
  }

  Map<String, dynamic> toJsonReSendPassword() {
    return {
      "email": email,
      "code": "$code1$code2$code3$code4",
      "new_password": password,
      "new_password_confirmation": confirmPassword,
    };
  }

  /////validators//////////////////////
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

  String? passwordValidator(String? password) {
    if (password == null || password.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }
    if (password.isValidPassword()) {
      return ValidationMessages.passwordLength;
    }
    return null;
  }

  String? confirmPasswordValidator(String? password) {
    if (password == null || password.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }

    if (password != this.password) {
      return ValidationMessages.notSamePassword;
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

    return null;
  }

  String? birthDateValidator(DateTime? birthDate) {
    final now = DateTime.now();
    if (birthDate == null) {
      return "أدخل تاريخ الميلاد";
    }
    if (!birthDate.isBefore(DateTime(now.year, now.month, now.day))) {
      return "لا يمكن أن يكون تاريخ الميلاد من المستقبل !";
    }

    return null;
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

  String? nationalityIdValidator(String? nationalityId) {
    if (nationalityId!.isEmpty || nationalityId.isWhiteSpace()) {
      return ValidationMessages.emptyField;
    }
    if (!nationalityId.isValidInternationalIDLength()) {
      return ValidationMessages.inValidNationalId;
    }

    return null;
  }

  String? codeValidator(String? code) {
    if (code!.isEmpty) {
      return "";
    }
    return null;
  }

  ////copy with//////////////////////////////////

  UserParam copyWith({
    String? first_name,
    String? father_name,
    String? last_name,
    DateTime? birth_date,
    String? phone,
    String? nationality_id,
    String? email,
    String? password,
    String? confirmPassword,
    int? regionId,
    int? townId,
    int? governorateId,
    String? code1,
    String? code2,
    String? code3,
    String? code4,
  }) {
    return UserParam(
        first_name ?? this.first_name,
        father_name ?? this.father_name,
        last_name ?? this.last_name,
        birth_date ?? this.birth_date,
        phone ?? this.phone,
        nationality_id ?? this.nationality_id,
        email ?? this.email,
        password ?? this.password,
        confirmPassword ?? this.confirmPassword,
        regionId ?? this.regionId,
        townId ?? this.townId,
        governorateId ?? this.governorateId,
        code1 ?? this.code1,
        code2 ?? this.code2,
        code3 ?? this.code3,
        code4 ?? this.code4);
  }
}
