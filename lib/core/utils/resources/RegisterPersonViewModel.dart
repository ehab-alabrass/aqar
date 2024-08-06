//
//
// import 'package:aqar_service/constants/appConfig.dart';
// import 'package:aqar_service/constants/utils/string_extension.dart';
// import 'package:image_picker/image_picker.dart';
//
// class RegisterPersonViewModel {
//
//   //////////////////////////////
//   static const  _18_Years = Duration(days: 18*365);
//   ///////////////////////////
//   final String? first_name;
//   final String? father_name;
//   final String? last_name;
//   final DateTime? birth_date;
//   final String? phone;
//   final String? nationality_id;
//   RegisterPersonViewModel(
//
//
//       this.first_name,
//       this.father_name,
//       this.last_name,
//       this.birth_date,
//       this.phone,
//       this.nationality_id,
//
//     );
//
//   factory RegisterPersonViewModel.newAuth() {
//     return RegisterPersonViewModel( null, null, null, DateTime.now().subtract( _18_Years), null,
//         null);
//   }
//
//
//
//   /////////////////////////////////////////////////////////////////////
//   bool get birthDateIsValid => birthDateValidator(birth_date) == null;
//   bool get fNameISValid => nameValidator(first_name) == null;
//   bool get faNameISValid => nameValidator(father_name) == null;
//   bool get lNameISValid => nameValidator(last_name) == null;
//   bool get phoneIsValid => phoneValidator(phone) ==null;
//   bool get  nationalityIdIsVAlid =>nationalityIdValidator(nationality_id)==null;
//   /////////////////////////////////////////////////////////////
//
//
// bool isValidPerson ()=>fNameISValid&&
//     faNameISValid&&
//     lNameISValid&&
//   phoneIsValid&&
//   nationalityIdIsVAlid&&birthDateIsValid;
//
//
//
//   bool nameValid() {
//     return faNameISValid && fNameISValid && lNameISValid;
//   }
//
//
//
//
//   bool isValidRegister() {
//     return fNameISValid;
//   }
//
//   String? phoneValidator(String ?phone){
//     if(phone!.isEmpty){
//       return "يجب ملئ الحقل";
//     }
//
//     if(!(phone.startsWith('93')||phone.startsWith('94')||phone.startsWith('95')||phone.startsWith('96')||phone.startsWith('98')||phone.startsWith('99'))){
//       return "رقم غير صالح";
//
//     }
//
//     if(phone.isValidPhoneLingth())
//       {
//         return "رقم غير صالح";
//
//       }
//
//
//
//
//
//
//
//
//     return null;
//
//
//   }
//
//   String? birthDateValidator(DateTime? birthDate) {
//     final now = DateTime.now();
//     if (birthDate == null) {
//       return "أدخل تاريخ الميلاد";
//     }
//     if (!birthDate.isBefore(DateTime(now.year, now.month, now.day))) {
//       return "لا يمكن أن يكون تاريخ الميلاد من المستقبل !";
//     }
//
//     return null;
//   }
//
//   String? nameValidator(String? name) {
//     if (name!.isEmpty || name.isWhiteSpace()) {
//       return emptyField;
//     }
//     if (name.isValidNameString()) {
//       return inValidNAme;
//     }
//     if (name.isValidNameMaxLenght()) {
//       return longName;
//     }
//
//     if (name.isValidNameMinLenght()) {
//       return shortName;
//     }
//
//     return null;
//   }
//
//  String? nationalityIdValidator(String? nationalityId) {
//     if(nationalityId!.isEmpty || nationalityId.isWhiteSpace() ){
//       return emptyField;
//     }
//     if(!nationalityId.isValidInternationalIDLength())
//       {
//         return inValidNationalId;
//       }
//
//    return null;
//  }
//
//
//
//
//   RegisterPersonViewModel copyWith({
//
//
//     String? first_name,
//     String? father_name,
//     String? last_name,
//     DateTime? birth_date,
//     String? phone,
//     String? nationality_id,
//
//   }) {
//     return RegisterPersonViewModel(
//
//
//         first_name ?? this.first_name,
//         father_name ?? this.father_name,
//         last_name ?? this.last_name,
//         birth_date ?? this.birth_date,
//         phone ?? this.phone,
//         nationality_id ?? this.nationality_id,
//
//        );
//   }
//
//
//
//
// }
