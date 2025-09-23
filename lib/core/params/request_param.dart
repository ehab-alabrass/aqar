import 'package:aqar/core/utils/extensions/string_extension.dart';

class RequestParam {
  int? propertyID;
  int? typePublicationId;
  String? serialNumber;
  String? description;
  String? phone;

  RequestParam(this.propertyID, this.typePublicationId, this.serialNumber,
      this.description, this.phone);

  factory RequestParam.newRequest() {
    return RequestParam(null, null, null, "لايوجد", null);
  }

  Map<String, dynamic> toJson() {
    return {
      'property_id': propertyID,
      'type_publication_id': typePublicationId,
      'serial_number': serialNumber,
      'description': description,
      'phone_number': phone
    };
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

  RequestParam copyWith(
      {int? propertyID,
      int? typePublicationId,
      String? serialNumber,
      String? description,
      String? phone}) {
    return RequestParam(
        propertyID ?? this.propertyID,
        typePublicationId ?? this.typePublicationId,
        serialNumber ?? this.serialNumber,
        description ?? this.description,
        phone ?? this.phone);
  }
}
