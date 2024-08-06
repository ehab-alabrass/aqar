// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Property Photos`
  String get propertyPhotoString {
    return Intl.message(
      'Property Photos',
      name: 'propertyPhotoString',
      desc: '',
      args: [],
    );
  }

  /// `Ownership Photos`
  String get ownerShipPhotoString {
    return Intl.message(
      'Ownership Photos',
      name: 'ownerShipPhotoString',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get loginText {
    return Intl.message(
      'Log In',
      name: 'loginText',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get emailText {
    return Intl.message(
      'Email',
      name: 'emailText',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get passwordText {
    return Intl.message(
      'Password',
      name: 'passwordText',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPasswordText {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPasswordText',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get passwordForget {
    return Intl.message(
      'Forgot Password?',
      name: 'passwordForget',
      desc: '',
      args: [],
    );
  }

  /// `assets/images/BG.jpg`
  String get backgroundImage1 {
    return Intl.message(
      'assets/images/BG.jpg',
      name: 'backgroundImage1',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Google`
  String get googleText {
    return Intl.message(
      'Google',
      name: 'googleText',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message(
      'Send',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message(
      'Or',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get reSendButtonText {
    return Intl.message(
      'Resend',
      name: 'reSendButtonText',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get verification {
    return Intl.message(
      'Verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the verification code`
  String get otpText {
    return Intl.message(
      'Please enter the verification code',
      name: 'otpText',
      desc: '',
      args: [],
    );
  }

  /// `Enter contact information`
  String get verificationOrder {
    return Intl.message(
      'Enter contact information',
      name: 'verificationOrder',
      desc: '',
      args: [],
    );
  }

  /// `Request Type`
  String get requestType {
    return Intl.message(
      'Request Type',
      name: 'requestType',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get addressProperty {
    return Intl.message(
      'Address',
      name: 'addressProperty',
      desc: '',
      args: [],
    );
  }

  /// `Features`
  String get features {
    return Intl.message(
      'Features',
      name: 'features',
      desc: '',
      args: [],
    );
  }

  /// `Property Type`
  String get propertyTypeString {
    return Intl.message(
      'Property Type',
      name: 'propertyTypeString',
      desc: '',
      args: [],
    );
  }

  /// `Cladding`
  String get claddingProperty {
    return Intl.message(
      'Cladding',
      name: 'claddingProperty',
      desc: '',
      args: [],
    );
  }

  /// `Ownership`
  String get ownerShip {
    return Intl.message(
      'Ownership',
      name: 'ownerShip',
      desc: '',
      args: [],
    );
  }

  /// `Number of Rooms`
  String get roomNumbers {
    return Intl.message(
      'Number of Rooms',
      name: 'roomNumbers',
      desc: '',
      args: [],
    );
  }

  /// `Number of Floors`
  String get floorNumbersString {
    return Intl.message(
      'Number of Floors',
      name: 'floorNumbersString',
      desc: '',
      args: [],
    );
  }

  /// `Floor Number`
  String get floorNumberString {
    return Intl.message(
      'Floor Number',
      name: 'floorNumberString',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'de'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
