//
//
// class AccountViewModel{
//   final String? email;
//   final String? password;
//   final String? confirmPassword;
//
//   AccountViewModel(
//       this.confirmPassword,
//       this.password,
//       this.email
//       );
//
//
//   factory AccountViewModel.newAccount(){
//     return AccountViewModel(null, null, null);
//
//   }
//
//
//   bool get emailIsValid => emailValidator(email) == null;
//   bool get passwordIsValid => passwordValidator(password) == null;
//   bool get confirmPasswordIsValid => confirmPasswordValidator(confirmPassword) == null;
//
//   bool isValid() => emailIsValid && passwordIsValid && confirmPasswordIsValid;
//   bool isEmailValid() => emailIsValid;
//   bool isPasswordValid() => passwordIsValid;
//   bool isResetPasswordValid() =>
//
//           passwordIsValid &&
//           confirmPasswordIsValid;
//
//
//   bool isValidReset() => passwordIsValid && confirmPasswordIsValid;
//
//   String? emailValidator(String? email) {
//     ////  عودة من أجل ==null
//     if (email==null || email.isWhiteSpace()) {
//       return emptyField;
//     }
//     if (!email.isValidEmail()) {
//       return inValidEmail;
//     }
//     return null;
//   }
//
//   String? passwordValidator(String? password) {
//     if (password==null || password.isWhiteSpace()) {
//       return emptyField;
//     }
//     if (password.isValidPassword()) {
//       return passwordLength;
//     }
//     return null;
//   }
//
//   String? confirmPasswordValidator(String? password ) {
//     if (password==null || password.isWhiteSpace()) {
//       return emptyField;
//     }
//     if(this.password == null){
//       return "أملاء الحقل السابق أولا";
//     }
//     if (password !=this.password) {
//       return notSamePassword;
//     }
//     return null;
//   }
//
//   AccountViewModel copyWith({
//     String?email,
//     String?password,
//     String?confirmPassword
//
// }){
//     return AccountViewModel(
//       confirmPassword??this.confirmPassword,
//       password??this.password,
//       email??this.email,
//
//
//     );
//
// }
//
//
//
//
// }