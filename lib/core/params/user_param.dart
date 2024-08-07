import 'package:aqar/core/utils/constatnts/validation_messages.dart';
import 'package:aqar/core/utils/extensions/string_extension.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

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
      this.governorateId);

  static const _18_Years = Duration(days: 18 * 365);

  ////////////factory/////////////////////////////
  factory UserParam.newUser() {
    return UserParam(null, null, null, DateTime.now().subtract(_18_Years), null,
        null, null, null, null, null, null, null);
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

  Future<FormData> toJsonRegister(XFile? imageProfile) async {
    final MultipartFile? file;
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
    return {"email": email, "passowrd": password};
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

    if (!(phone.startsWith('93') ||
        phone.startsWith('94') ||
        phone.startsWith('95') ||
        phone.startsWith('96') ||
        phone.startsWith('98') ||
        phone.startsWith('99'))) {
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
        governorateId ?? this.governorateId);
  }
}
