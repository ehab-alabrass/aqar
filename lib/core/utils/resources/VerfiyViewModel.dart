class VerifyViewModel {
  final String? code1;
  final String? code2;
  final String? code3;
  final String? code4;

  VerifyViewModel(
    this.code1,
    this.code2,
    this.code3,
    this.code4,
  );
  factory VerifyViewModel.newCode() {
    return VerifyViewModel(null, null, null, null);
  }

  bool get code1IsValid => codeValidator(code1) == null;
  bool get code2IsValid => codeValidator(code2) == null;
  bool get code3IsValid => codeValidator(code3) == null;
  bool get code4IsValid => codeValidator(code4) == null;

  bool verifyCodeValid() =>
      code1IsValid && code2IsValid && code3IsValid && code4IsValid;

  String? codeValidator(String? code) {
    if (code!.isEmpty) {
      return "";
    }
    return null;
  }

  String? codeValidator2(String? code) {
    if (code!.isEmpty) {
      return "";
    }
    return null;
  }

  String? codeValidator3(String? code) {
    if (code!.isEmpty) {
      return "";
    }
    return null;
  }

  String? codeValidator4(String? code) {
    if (code!.isEmpty) {
      return "";
    }
    return null;
  }

  VerifyViewModel copyWith({
    String? code1,
    String? code2,
    String? code3,
    String? code4,
  }) {
    return VerifyViewModel(
      code1 ?? this.code1,
      code2 ?? this.code2,
      code3 ?? this.code3,
      code4 ?? this.code4,
    );
  }
}
