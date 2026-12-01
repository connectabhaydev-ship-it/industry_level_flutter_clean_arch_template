import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @kSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get kSomethingWentWrong;

  /// No description provided for @kYouAreOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get kYouAreOffline;

  /// No description provided for @kYouAreOnline.
  ///
  /// In en, this message translates to:
  /// **'You are back online'**
  String get kYouAreOnline;

  /// No description provided for @kSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get kSessionExpired;

  /// No description provided for @kCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get kCancel;

  /// No description provided for @kOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get kOpenSettings;

  /// No description provided for @kPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Permission Required'**
  String get kPermissionRequired;

  /// No description provided for @kPermissionRequiredDescription.
  ///
  /// In en, this message translates to:
  /// **'This permission is required to use this feature. Please enable it in settings.'**
  String get kPermissionRequiredDescription;

  /// No description provided for @kErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The connection timed out. Please check your internet connection.'**
  String get kErrorTimeout;

  /// No description provided for @kErrorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get kErrorNoInternet;

  /// No description provided for @kErrorBadCertificate.
  ///
  /// In en, this message translates to:
  /// **'The connection is not secure.'**
  String get kErrorBadCertificate;

  /// No description provided for @kErrorDataFormat.
  ///
  /// In en, this message translates to:
  /// **'Received data in an unexpected format.'**
  String get kErrorDataFormat;

  /// No description provided for @kErrorServer.
  ///
  /// In en, this message translates to:
  /// **'The server is not responding ({statusCode}). Please try again in a moment.'**
  String kErrorServer(int statusCode);

  /// No description provided for @kErrorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'Received an invalid response from the server ({statusCode}).'**
  String kErrorBadResponse(int statusCode);

  /// No description provided for @kFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get kFieldRequired;

  /// No description provided for @kEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get kEmailRequired;

  /// No description provided for @kInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get kInvalidEmail;

  /// No description provided for @kPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get kPasswordRequired;

  /// No description provided for @kInvalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters, include an uppercase letter, a number, and a special character'**
  String get kInvalidPassword;

  /// No description provided for @kConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get kConfirmPasswordRequired;

  /// No description provided for @kPasswordDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get kPasswordDoNotMatch;

  /// No description provided for @kNewPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'New password is required'**
  String get kNewPasswordRequired;

  /// No description provided for @kInvalidNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password must be at least 8 characters, include an uppercase letter, a number, and a special character'**
  String get kInvalidNewPassword;

  /// No description provided for @kOldNewCannotBeSame.
  ///
  /// In en, this message translates to:
  /// **'New password cannot be the same as the old password'**
  String get kOldNewCannotBeSame;

  /// No description provided for @kNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get kNameRequired;

  /// No description provided for @kInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid name'**
  String get kInvalidName;

  /// No description provided for @kFirstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get kFirstNameRequired;

  /// No description provided for @kInvalidFirstName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid first name'**
  String get kInvalidFirstName;

  /// No description provided for @kLastNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Last name is required'**
  String get kLastNameRequired;

  /// No description provided for @kInvalidLastName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid last name'**
  String get kInvalidLastName;

  /// No description provided for @kUsernameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Username cannot be empty'**
  String get kUsernameEmpty;

  /// No description provided for @kUsernameLengthError.
  ///
  /// In en, this message translates to:
  /// **'Username must be between 3 and 16 characters'**
  String get kUsernameLengthError;

  /// No description provided for @kUsernameInvalidChars.
  ///
  /// In en, this message translates to:
  /// **'Username can contain only letters, numbers, _ and -'**
  String get kUsernameInvalidChars;

  /// No description provided for @kMobileNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get kMobileNumberRequired;

  /// No description provided for @kInvalidMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number must contain only digits and be 7 to 15 digits long'**
  String get kInvalidMobileNumber;

  /// No description provided for @kOtpRequired.
  ///
  /// In en, this message translates to:
  /// **'OTP is required'**
  String get kOtpRequired;

  /// No description provided for @kOtpWrongLength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be {length} digits long'**
  String kOtpWrongLength(int length);

  /// No description provided for @kOtpDigitsOnly.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain digits only'**
  String get kOtpDigitsOnly;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
