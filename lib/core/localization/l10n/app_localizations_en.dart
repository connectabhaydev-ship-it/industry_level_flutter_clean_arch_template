// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get kSomethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get kYouAreOffline => 'You are offline';

  @override
  String get kYouAreOnline => 'You are back online';

  @override
  String get kSessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get kCancel => 'Cancel';

  @override
  String get kOpenSettings => 'Open Settings';

  @override
  String get kPermissionRequired => 'Permission Required';

  @override
  String get kPermissionRequiredDescription =>
      'This permission is required to use this feature. Please enable it in settings.';

  @override
  String get kErrorTimeout =>
      'The connection timed out. Please check your internet connection.';

  @override
  String get kErrorNoInternet => 'No internet connection.';

  @override
  String get kErrorBadCertificate => 'The connection is not secure.';

  @override
  String get kErrorDataFormat => 'Received data in an unexpected format.';

  @override
  String kErrorServer(int statusCode) {
    return 'The server is not responding ($statusCode). Please try again in a moment.';
  }

  @override
  String kErrorBadResponse(int statusCode) {
    return 'Received an invalid response from the server ($statusCode).';
  }

  @override
  String get kFieldRequired => 'This field is required';

  @override
  String get kEmailRequired => 'Email is required';

  @override
  String get kInvalidEmail => 'Please enter a valid email address';

  @override
  String get kPasswordRequired => 'Password is required';

  @override
  String get kInvalidPassword =>
      'Password must be at least 8 characters, include an uppercase letter, a number, and a special character';

  @override
  String get kConfirmPasswordRequired => 'Please confirm your password';

  @override
  String get kPasswordDoNotMatch => 'Passwords do not match';

  @override
  String get kNewPasswordRequired => 'New password is required';

  @override
  String get kInvalidNewPassword =>
      'New password must be at least 8 characters, include an uppercase letter, a number, and a special character';

  @override
  String get kOldNewCannotBeSame =>
      'New password cannot be the same as the old password';

  @override
  String get kNameRequired => 'Name is required';

  @override
  String get kInvalidName => 'Please enter a valid name';

  @override
  String get kFirstNameRequired => 'First name is required';

  @override
  String get kInvalidFirstName => 'Please enter a valid first name';

  @override
  String get kLastNameRequired => 'Last name is required';

  @override
  String get kInvalidLastName => 'Please enter a valid last name';

  @override
  String get kUsernameEmpty => 'Username cannot be empty';

  @override
  String get kUsernameLengthError =>
      'Username must be between 3 and 16 characters';

  @override
  String get kUsernameInvalidChars =>
      'Username can contain only letters, numbers, _ and -';

  @override
  String get kMobileNumberRequired => 'Phone number is required';

  @override
  String get kInvalidMobileNumber =>
      'Phone number must contain only digits and be 7 to 15 digits long';

  @override
  String get kOtpRequired => 'OTP is required';

  @override
  String kOtpWrongLength(int length) {
    return 'OTP must be $length digits long';
  }

  @override
  String get kOtpDigitsOnly => 'OTP must contain digits only';
}
