import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @helloWorld.
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// No description provided for @common_button_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get common_button_save;

  /// No description provided for @common_button_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_button_cancel;

  /// No description provided for @common_button_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get common_button_delete;

  /// No description provided for @common_button_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get common_button_reset;

  /// No description provided for @common_button_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_button_close;

  /// No description provided for @common_button_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get common_button_ok;

  /// No description provided for @common_button_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get common_button_yes;

  /// No description provided for @common_button_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get common_button_no;

  /// No description provided for @common_button_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get common_button_back;

  /// No description provided for @common_button_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get common_button_next;

  /// No description provided for @common_button_add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get common_button_add;

  /// No description provided for @common_button_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get common_button_edit;

  /// No description provided for @common_button_view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get common_button_view;

  /// No description provided for @user_form_title.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user_form_title;

  /// No description provided for @user_form_firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get user_form_firstName;

  /// No description provided for @user_form_lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get user_form_lastName;

  /// No description provided for @user_form_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get user_form_email;

  /// No description provided for @user_form_birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get user_form_birthDate;

  /// No description provided for @user_form_notFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get user_form_notFound;

  /// No description provided for @users_list_notFound.
  ///
  /// In en, this message translates to:
  /// **'Users not found'**
  String get users_list_notFound;

  /// No description provided for @auth_form_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get auth_form_email;

  /// No description provided for @auth_form_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get auth_form_password;

  /// No description provided for @auth_form_button_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get auth_form_button_logout;

  /// No description provided for @auth_form_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get auth_form_login;

  /// No description provided for @auth_form_register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get auth_form_register;

  /// No description provided for @auth_form_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get auth_form_forgot_password;

  /// No description provided for @auth_form_reset_password.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get auth_form_reset_password;

  /// No description provided for @auth_form_current_password.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get auth_form_current_password;

  /// No description provided for @auth_form_new_password.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get auth_form_new_password;

  /// No description provided for @auth_form_change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get auth_form_change_password;

  /// No description provided for @auth_form_code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get auth_form_code;

  /// No description provided for @page_title_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get page_title_login;

  /// No description provided for @date_difference_just_now.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get date_difference_just_now;

  /// No description provided for @date_difference_seconds_ago.
  ///
  /// In en, this message translates to:
  /// **'seconds ago'**
  String get date_difference_seconds_ago;

  /// No description provided for @date_difference_minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'minutes ago'**
  String get date_difference_minutes_ago;

  /// No description provided for @date_difference_hours_ago.
  ///
  /// In en, this message translates to:
  /// **'hours ago'**
  String get date_difference_hours_ago;

  /// No description provided for @date_difference_days_ago.
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get date_difference_days_ago;

  /// No description provided for @date_difference_weeks_ago.
  ///
  /// In en, this message translates to:
  /// **'weeks ago'**
  String get date_difference_weeks_ago;

  /// No description provided for @date_difference_months_ago.
  ///
  /// In en, this message translates to:
  /// **'months ago'**
  String get date_difference_months_ago;

  /// No description provided for @date_difference_years_ago.
  ///
  /// In en, this message translates to:
  /// **'years ago'**
  String get date_difference_years_ago;

  /// No description provided for @logout_confirmation_title.
  ///
  /// In en, this message translates to:
  /// **'Logout Confirmation'**
  String get logout_confirmation_title;

  /// No description provided for @logout_confirmation_message.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logout_confirmation_message;

  /// No description provided for @data_range_input_start.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get data_range_input_start;

  /// No description provided for @data_range_input_end.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get data_range_input_end;

  /// No description provided for @data_range_input_start_required_error.
  ///
  /// In en, this message translates to:
  /// **'Start date is required'**
  String get data_range_input_start_required_error;

  /// No description provided for @data_range_input_start_before_end_error.
  ///
  /// In en, this message translates to:
  /// **'Start date must be before end date'**
  String get data_range_input_start_before_end_error;

  /// No description provided for @data_range_input_end_required_error.
  ///
  /// In en, this message translates to:
  /// **'End date is required'**
  String get data_range_input_end_required_error;

  /// No description provided for @data_range_input_end_after_start_error.
  ///
  /// In en, this message translates to:
  /// **'End date must be after start date'**
  String get data_range_input_end_after_start_error;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
