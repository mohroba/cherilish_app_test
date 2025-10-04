import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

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
    Locale('ar'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('ru'),
    Locale('sv'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh')
  ];

  /// No description provided for @mobile_number.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobile_number;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @remember_me.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get remember_me;

  /// No description provided for @forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password ?'**
  String get forgot_password;

  /// No description provided for @forgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password!'**
  String get forgot;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @login_capital.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get login_capital;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'REGISTER'**
  String get register;

  /// No description provided for @send_otp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get send_otp;

  /// No description provided for @subscirpitonError.
  ///
  /// In en, this message translates to:
  /// **'Your plan is exceeded! Please subscribe for more. '**
  String get subscirpitonError;

  /// No description provided for @dont_have_an_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t you have an account?'**
  String get dont_have_an_account;

  /// No description provided for @do_you_have_account.
  ///
  /// In en, this message translates to:
  /// **'Do you already have an account?'**
  String get do_you_have_account;

  /// No description provided for @already_have_an_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get already_have_an_account;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @otp_verification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification! '**
  String get otp_verification;

  /// No description provided for @dont_receive_a_otp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive a OTP? '**
  String get dont_receive_a_otp;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @set_password.
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get set_password;

  /// No description provided for @reenter_password.
  ///
  /// In en, this message translates to:
  /// **'Re-enter Password'**
  String get reenter_password;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @create_an_account.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get create_an_account;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @your_basic_details.
  ///
  /// In en, this message translates to:
  /// **'Your basic details'**
  String get your_basic_details;

  /// No description provided for @first_Name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get first_Name;

  /// No description provided for @enter_first_fame.
  ///
  /// In en, this message translates to:
  /// **'Enter first name'**
  String get enter_first_fame;

  /// No description provided for @enter_last_fame.
  ///
  /// In en, this message translates to:
  /// **'Enter last name'**
  String get enter_last_fame;

  /// No description provided for @last_fame.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get last_fame;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @select_gender.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get select_gender;

  /// No description provided for @profile_type.
  ///
  /// In en, this message translates to:
  /// **'Profile Type'**
  String get profile_type;

  /// No description provided for @select_profile_type.
  ///
  /// In en, this message translates to:
  /// **'Select profile type'**
  String get select_profile_type;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @looking_for.
  ///
  /// In en, this message translates to:
  /// **'Looking for?'**
  String get looking_for;

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @your_interests.
  ///
  /// In en, this message translates to:
  /// **'Your Interests'**
  String get your_interests;

  /// No description provided for @upload_your_photos.
  ///
  /// In en, this message translates to:
  /// **'Upload Your Photos'**
  String get upload_your_photos;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @change_photo.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get change_photo;

  /// No description provided for @upgrade_plan_to.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Plan to'**
  String get upgrade_plan_to;

  /// No description provided for @luxury_experience.
  ///
  /// In en, this message translates to:
  /// **'Luxury Experience'**
  String get luxury_experience;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @subscribe_now.
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribe_now;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @payment_options.
  ///
  /// In en, this message translates to:
  /// **'Payment Options'**
  String get payment_options;

  /// No description provided for @pay_now.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get pay_now;

  /// No description provided for @credit_debit_cards.
  ///
  /// In en, this message translates to:
  /// **'Credit & Debit Cards'**
  String get credit_debit_cards;

  /// No description provided for @your_payment.
  ///
  /// In en, this message translates to:
  /// **'Your payment'**
  String get your_payment;

  /// No description provided for @was_successful.
  ///
  /// In en, this message translates to:
  /// **'was successful!'**
  String get was_successful;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @what_is_your_native_language.
  ///
  /// In en, this message translates to:
  /// **'What is your native language?'**
  String get what_is_your_native_language;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @interests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get interests;

  /// No description provided for @marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital Status'**
  String get marital_status;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @religious_belief.
  ///
  /// In en, this message translates to:
  /// **'Religious Belief'**
  String get religious_belief;

  /// No description provided for @looking_for_.
  ///
  /// In en, this message translates to:
  /// **'Looking for'**
  String get looking_for_;

  /// No description provided for @see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get see_all;

  /// No description provided for @education_qualification.
  ///
  /// In en, this message translates to:
  /// **'Education Qualification'**
  String get education_qualification;

  /// No description provided for @profession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get profession;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @enter_location.
  ///
  /// In en, this message translates to:
  /// **'Enter location'**
  String get enter_location;

  /// No description provided for @select_qualification.
  ///
  /// In en, this message translates to:
  /// **'Select qualification'**
  String get select_qualification;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @km.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get km;

  /// No description provided for @say_hello.
  ///
  /// In en, this message translates to:
  /// **'It\'s a match say hello'**
  String get say_hello;

  /// No description provided for @say_helloonly.
  ///
  /// In en, this message translates to:
  /// **'Say hello'**
  String get say_helloonly;

  /// No description provided for @write_your_message.
  ///
  /// In en, this message translates to:
  /// **'Write your message'**
  String get write_your_message;

  /// No description provided for @change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get change_password;

  /// No description provided for @permissions_and_preferences.
  ///
  /// In en, this message translates to:
  /// **'Permissions and Preferences'**
  String get permissions_and_preferences;

  /// No description provided for @invite_friends.
  ///
  /// In en, this message translates to:
  /// **'Invite Friends'**
  String get invite_friends;

  /// No description provided for @rate_us_on_app_store.
  ///
  /// In en, this message translates to:
  /// **'Rate us on App Store'**
  String get rate_us_on_app_store;

  /// No description provided for @about_us.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get about_us;

  /// No description provided for @terms_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get terms_conditions;

  /// No description provided for @log_out.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get log_out;

  /// No description provided for @personal_info.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get personal_info;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @personal_information.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personal_information;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enter_email.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enter_email;

  /// No description provided for @dob.
  ///
  /// In en, this message translates to:
  /// **'DOB'**
  String get dob;

  /// No description provided for @select_dob.
  ///
  /// In en, this message translates to:
  /// **'Select DOB'**
  String get select_dob;

  /// No description provided for @personal_details.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get personal_details;

  /// No description provided for @professional_details.
  ///
  /// In en, this message translates to:
  /// **'Professional Details'**
  String get professional_details;

  /// No description provided for @select_profession.
  ///
  /// In en, this message translates to:
  /// **'Select profession'**
  String get select_profession;

  /// No description provided for @other_details.
  ///
  /// In en, this message translates to:
  /// **'Other Details'**
  String get other_details;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @enter_bio.
  ///
  /// In en, this message translates to:
  /// **'Enter bio...'**
  String get enter_bio;

  /// No description provided for @current_password.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get current_password;

  /// No description provided for @hidden_album.
  ///
  /// In en, this message translates to:
  /// **'Hidden Album'**
  String get hidden_album;

  /// No description provided for @hide_profile.
  ///
  /// In en, this message translates to:
  /// **'Hide Profile'**
  String get hide_profile;

  /// No description provided for @video_call.
  ///
  /// In en, this message translates to:
  /// **'Video Call'**
  String get video_call;

  /// No description provided for @show_location.
  ///
  /// In en, this message translates to:
  /// **'Show Location'**
  String get show_location;

  /// No description provided for @hide_age.
  ///
  /// In en, this message translates to:
  /// **'Hide Age'**
  String get hide_age;

  /// No description provided for @all_notifications_for_all_users.
  ///
  /// In en, this message translates to:
  /// **'All Notifications for all users'**
  String get all_notifications_for_all_users;

  /// No description provided for @all_notifications_for_matches_only.
  ///
  /// In en, this message translates to:
  /// **'All Notifications for matches only'**
  String get all_notifications_for_matches_only;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @are_you_sure_to_logout_account.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to LOGOUT Account?'**
  String get are_you_sure_to_logout_account;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @we_are_sorry_that_youre_leaving.
  ///
  /// In en, this message translates to:
  /// **'We are sorry that you’re leaving!'**
  String get we_are_sorry_that_youre_leaving;

  /// No description provided for @before_you_disable.
  ///
  /// In en, this message translates to:
  /// **'Before you disable your account, can you tell us why you’re leaving?'**
  String get before_you_disable;

  /// No description provided for @already_have.
  ///
  /// In en, this message translates to:
  /// **'Already have partner'**
  String get already_have;

  /// No description provided for @found_partner.
  ///
  /// In en, this message translates to:
  /// **'Found partner'**
  String get found_partner;

  /// No description provided for @i_dont_find.
  ///
  /// In en, this message translates to:
  /// **'I don’t find it useful'**
  String get i_dont_find;

  /// No description provided for @i_have_safety_concernst_find.
  ///
  /// In en, this message translates to:
  /// **'I have safety concerns'**
  String get i_have_safety_concernst_find;

  /// No description provided for @did_not_like_the_app.
  ///
  /// In en, this message translates to:
  /// **'Did not like the App'**
  String get did_not_like_the_app;

  /// No description provided for @please_list_any_other_reasons.
  ///
  /// In en, this message translates to:
  /// **'Please list any other reasons'**
  String get please_list_any_other_reasons;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter...'**
  String get enter;

  /// No description provided for @do_you_want_to_get_free.
  ///
  /// In en, this message translates to:
  /// **'Do you want to get free 1 day full plan access to explore more features?'**
  String get do_you_want_to_get_free;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @please_enter_current_password.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Current Password.'**
  String get please_enter_current_password;

  /// No description provided for @please_enter_password.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Password.'**
  String get please_enter_password;

  /// No description provided for @please_enter_re_password.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Re-Password.'**
  String get please_enter_re_password;

  /// No description provided for @password_and_re_enter_password_should_be_different.
  ///
  /// In en, this message translates to:
  /// **'Password and Re-enter Password should be different.'**
  String get password_and_re_enter_password_should_be_different;

  /// No description provided for @new_password_should_be_different.
  ///
  /// In en, this message translates to:
  /// **'New password should be different from the current password.'**
  String get new_password_should_be_different;

  /// No description provided for @password_should_be_at_8_characters_long.
  ///
  /// In en, this message translates to:
  /// **'Password should be at least 8 characters long.'**
  String get password_should_be_at_8_characters_long;

  /// No description provided for @please_enter_a_mobile_number.
  ///
  /// In en, this message translates to:
  /// **'Please Enter a Mobile Number'**
  String get please_enter_a_mobile_number;

  /// No description provided for @mobile_number_should_be_between_8_and_12_digits.
  ///
  /// In en, this message translates to:
  /// **'Mobile number should be between 7 and 13 digits'**
  String get mobile_number_should_be_between_8_and_12_digits;

  /// No description provided for @back_to.
  ///
  /// In en, this message translates to:
  /// **'Back to '**
  String get back_to;

  /// No description provided for @please_enter_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Phone Number.'**
  String get please_enter_phone_number;

  /// No description provided for @please_enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Please Enter OTP.'**
  String get please_enter_otp;

  /// No description provided for @please_enter_re_enter_password.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Re-enter Password.'**
  String get please_enter_re_enter_password;

  /// No description provided for @password_and_re_enter_password_should_be_same.
  ///
  /// In en, this message translates to:
  /// **'Password and Re-enter Password should be same.'**
  String get password_and_re_enter_password_should_be_same;

  /// No description provided for @do_not_have_an_account.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get do_not_have_an_account;

  /// No description provided for @we_sent_your_otp_on.
  ///
  /// In en, this message translates to:
  /// **'We’ve sent your OTP on'**
  String get we_sent_your_otp_on;

  /// No description provided for @password_should_contain_at_least_one_special_character_one_number_and_one_alphabet.
  ///
  /// In en, this message translates to:
  /// **'Password should contain at least one special character, one number, and one alphabet.'**
  String
      get password_should_contain_at_least_one_special_character_one_number_and_one_alphabet;

  /// No description provided for @please_enter_first_name.
  ///
  /// In en, this message translates to:
  /// **'Please Enter First Name.'**
  String get please_enter_first_name;

  /// No description provided for @please_enter_last_name.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Last Name.'**
  String get please_enter_last_name;

  /// No description provided for @please_select_gender.
  ///
  /// In en, this message translates to:
  /// **'Please Select Gender.'**
  String get please_select_gender;

  /// No description provided for @please_enter_dob.
  ///
  /// In en, this message translates to:
  /// **'Please Enter DOB.'**
  String get please_enter_dob;

  /// No description provided for @please_enter_height.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Height.'**
  String get please_enter_height;

  /// No description provided for @religious_belief_optional.
  ///
  /// In en, this message translates to:
  /// **'Religious Belief (Optional).'**
  String get religious_belief_optional;

  /// No description provided for @select_religious_belief_optional.
  ///
  /// In en, this message translates to:
  /// **'Select Religious Belief (Optional).'**
  String get select_religious_belief_optional;

  /// No description provided for @select_religious.
  ///
  /// In en, this message translates to:
  /// **'Select Religious'**
  String get select_religious;

  /// No description provided for @marital_status_optional.
  ///
  /// In en, this message translates to:
  /// **'Marital Status (Optional)'**
  String get marital_status_optional;

  /// No description provided for @select_marital_status_optional.
  ///
  /// In en, this message translates to:
  /// **'Select Marital Status (Optional)'**
  String get select_marital_status_optional;

  /// No description provided for @cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get cm;

  /// No description provided for @profile_type_optional.
  ///
  /// In en, this message translates to:
  /// **'Profile Type (Optional)'**
  String get profile_type_optional;

  /// No description provided for @select_profile_type_optional.
  ///
  /// In en, this message translates to:
  /// **'Select Profile Type (Optional)'**
  String get select_profile_type_optional;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @payment_done.
  ///
  /// In en, this message translates to:
  /// **'Payment Done'**
  String get payment_done;

  /// No description provided for @let_psychology_guide_you.
  ///
  /// In en, this message translates to:
  /// **'Let Psychology Guide You to Your\nPerfect Partner'**
  String get let_psychology_guide_you;

  /// No description provided for @explore_minds.
  ///
  /// In en, this message translates to:
  /// **'Explore Minds.\nFind Your Match'**
  String get explore_minds;

  /// No description provided for @meet_in_real_time.
  ///
  /// In en, this message translates to:
  /// **'Meet in Real Time, Everywhere'**
  String get meet_in_real_time;

  /// No description provided for @make_every_moment.
  ///
  /// In en, this message translates to:
  /// **'Make Every Moment\nMemorable with\nSpontaneous Dating'**
  String get make_every_moment;

  /// No description provided for @let_cherlish_lead.
  ///
  /// In en, this message translates to:
  /// **'Let Cherlish Lead You to Like-Minded\nConnections'**
  String get let_cherlish_lead;

  /// No description provided for @friendship_by_design.
  ///
  /// In en, this message translates to:
  /// **'Friendship by\nDesign'**
  String get friendship_by_design;

  /// No description provided for @let_captivating_images.
  ///
  /// In en, this message translates to:
  /// **'Let Captivating Images Guide You\nto Love'**
  String get let_captivating_images;

  /// No description provided for @cherlish_connecting_souls.
  ///
  /// In en, this message translates to:
  /// **'Cherlish Connecting\nSouls, Creating Bonds'**
  String get cherlish_connecting_souls;

  /// No description provided for @skip_to_home.
  ///
  /// In en, this message translates to:
  /// **'Skip To Home'**
  String get skip_to_home;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @select_looking.
  ///
  /// In en, this message translates to:
  /// **'Select Looking'**
  String get select_looking;

  /// No description provided for @select_marital.
  ///
  /// In en, this message translates to:
  /// **'Select Marital'**
  String get select_marital;

  /// No description provided for @show_results.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get show_results;

  /// No description provided for @mark_as_all_read.
  ///
  /// In en, this message translates to:
  /// **'Mark As All Read'**
  String get mark_as_all_read;

  /// No description provided for @mark_as_all_unread.
  ///
  /// In en, this message translates to:
  /// **'Mark As All Unread'**
  String get mark_as_all_unread;

  /// No description provided for @delete_all.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get delete_all;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers;

  /// No description provided for @read_more.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get read_more;

  /// No description provided for @show_less.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get show_less;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @basic_details.
  ///
  /// In en, this message translates to:
  /// **'Basic Details'**
  String get basic_details;

  /// No description provided for @please_enter_an_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter an email'**
  String get please_enter_an_email;

  /// No description provided for @please_enter_a_valid_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get please_enter_a_valid_email;

  /// No description provided for @change_language.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get change_language;

  /// No description provided for @update_your_location.
  ///
  /// In en, this message translates to:
  /// **'Update Your Location'**
  String get update_your_location;

  /// No description provided for @search_your_location.
  ///
  /// In en, this message translates to:
  /// **'Search your location'**
  String get search_your_location;

  /// No description provided for @confirm_address.
  ///
  /// In en, this message translates to:
  /// **'Confirm Address'**
  String get confirm_address;

  /// No description provided for @valid_till.
  ///
  /// In en, this message translates to:
  /// **'Valid till'**
  String get valid_till;

  /// No description provided for @you_get.
  ///
  /// In en, this message translates to:
  /// **'You get'**
  String get you_get;

  /// No description provided for @use_code.
  ///
  /// In en, this message translates to:
  /// **'Use Code'**
  String get use_code;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @valid_until.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get valid_until;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Liked you'**
  String get following;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get followers;

  /// No description provided for @away.
  ///
  /// In en, this message translates to:
  /// **'away'**
  String get away;

  /// No description provided for @do_you_want_to_like_this_profile.
  ///
  /// In en, this message translates to:
  /// **'Do you want to like this profile?'**
  String get do_you_want_to_like_this_profile;

  /// No description provided for @upgrade_plan.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Plan'**
  String get upgrade_plan;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @oK.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get oK;

  /// No description provided for @choose_from_gallery.
  ///
  /// In en, this message translates to:
  /// **'Choose From Gallery'**
  String get choose_from_gallery;

  /// No description provided for @click_from_camera.
  ///
  /// In en, this message translates to:
  /// **'Click From Camera'**
  String get click_from_camera;

  /// No description provided for @please_create_an_account_to_access_this_feature.
  ///
  /// In en, this message translates to:
  /// **'please Create an account to access this feature!'**
  String get please_create_an_account_to_access_this_feature;

  /// No description provided for @please_click_back_again_to_exit.
  ///
  /// In en, this message translates to:
  /// **'Please click back again to exit'**
  String get please_click_back_again_to_exit;

  /// No description provided for @please_wait_for_payment_in_processing.
  ///
  /// In en, this message translates to:
  /// **'Please wait for payment in processing.'**
  String get please_wait_for_payment_in_processing;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @sek.
  ///
  /// In en, this message translates to:
  /// **'SEK'**
  String get sek;

  /// No description provided for @payment_option.
  ///
  /// In en, this message translates to:
  /// **'Payment Option'**
  String get payment_option;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @plan_summary.
  ///
  /// In en, this message translates to:
  /// **'Plan Summary'**
  String get plan_summary;

  /// No description provided for @your_plan_includes.
  ///
  /// In en, this message translates to:
  /// **'Your plan includes'**
  String get your_plan_includes;

  /// No description provided for @apply_coupon_code.
  ///
  /// In en, this message translates to:
  /// **'Apply Coupon Code'**
  String get apply_coupon_code;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'APPLY'**
  String get apply;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @enter_coupon_code.
  ///
  /// In en, this message translates to:
  /// **'Enter Coupon Code'**
  String get enter_coupon_code;

  /// No description provided for @plan_price.
  ///
  /// In en, this message translates to:
  /// **'Plan Price'**
  String get plan_price;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @please_enter_coupon_code.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Coupon Code'**
  String get please_enter_coupon_code;

  /// No description provided for @invalid_coupon_code.
  ///
  /// In en, this message translates to:
  /// **'Invalid Coupon Code.'**
  String get invalid_coupon_code;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @please_select_height_in_ft.
  ///
  /// In en, this message translates to:
  /// **'Please Select height in ft'**
  String get please_select_height_in_ft;

  /// No description provided for @please_select_height_in_cm.
  ///
  /// In en, this message translates to:
  /// **'Please Select height in cm'**
  String get please_select_height_in_cm;

  /// No description provided for @ft.
  ///
  /// In en, this message translates to:
  /// **'ft'**
  String get ft;

  /// No description provided for @inches.
  ///
  /// In en, this message translates to:
  /// **'inches'**
  String get inches;

  /// No description provided for @please_select_weight_in_kg.
  ///
  /// In en, this message translates to:
  /// **'Please Select weight in kg'**
  String get please_select_weight_in_kg;

  /// No description provided for @please_select_weight_in_pound.
  ///
  /// In en, this message translates to:
  /// **'Please Select weight in pound'**
  String get please_select_weight_in_pound;

  /// No description provided for @kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @lb.
  ///
  /// In en, this message translates to:
  /// **'lb'**
  String get lb;

  /// No description provided for @read_notification.
  ///
  /// In en, this message translates to:
  /// **'Read Notification'**
  String get read_notification;

  /// No description provided for @delete_notification.
  ///
  /// In en, this message translates to:
  /// **'Delete Notification'**
  String get delete_notification;

  /// No description provided for @it_s_a_match.
  ///
  /// In en, this message translates to:
  /// **'It’s a Match'**
  String get it_s_a_match;

  /// No description provided for @start_a_conversation_now_with_each_other.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation now with each other'**
  String get start_a_conversation_now_with_each_other;

  /// No description provided for @active_now.
  ///
  /// In en, this message translates to:
  /// **'Active Now'**
  String get active_now;

  /// No description provided for @no_data_found.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get no_data_found;

  /// No description provided for @your_free_plan_is_expired.
  ///
  /// In en, this message translates to:
  /// **'Your free plan is expired please update the plan'**
  String get your_free_plan_is_expired;

  /// No description provided for @please_enter_your_reason.
  ///
  /// In en, this message translates to:
  /// **'Please enter your reason!'**
  String get please_enter_your_reason;

  /// No description provided for @the_coupon_code_is_a_copy.
  ///
  /// In en, this message translates to:
  /// **'The coupon code is a copy'**
  String get the_coupon_code_is_a_copy;

  /// No description provided for @view_profile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get view_profile;

  /// No description provided for @are_you_sure_to_report_this.
  ///
  /// In en, this message translates to:
  /// **'Are You Sure to Report This'**
  String get are_you_sure_to_report_this;

  /// No description provided for @enter_message.
  ///
  /// In en, this message translates to:
  /// **'Enter message....'**
  String get enter_message;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @clear_chat.
  ///
  /// In en, this message translates to:
  /// **'Clear Chat'**
  String get clear_chat;

  /// No description provided for @please_enter_your_current_password.
  ///
  /// In en, this message translates to:
  /// **'Please Enter your Current Password.'**
  String get please_enter_your_current_password;

  /// No description provided for @the_new_password_should_be_different_from_the_current_password.
  ///
  /// In en, this message translates to:
  /// **'The new password should be different from the current password.'**
  String get the_new_password_should_be_different_from_the_current_password;

  /// No description provided for @password_should_be_at_least_8_characters_long.
  ///
  /// In en, this message translates to:
  /// **'Password should be at least 8 characters long.'**
  String get password_should_be_at_least_8_characters_long;

  /// No description provided for @please_Enter_your_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Please Enter your Phone Number.'**
  String get please_Enter_your_phone_number;

  /// No description provided for @turn_on_location_service.
  ///
  /// In en, this message translates to:
  /// **'Turn on location service!'**
  String get turn_on_location_service;

  /// No description provided for @permission_required.
  ///
  /// In en, this message translates to:
  /// **'Permission required'**
  String get permission_required;

  /// No description provided for @payment_summary.
  ///
  /// In en, this message translates to:
  /// **'Payment Summary'**
  String get payment_summary;

  /// No description provided for @you_have_denied_location.
  ///
  /// In en, this message translates to:
  /// **'You have denied location permission forever. If you want to use this feature you must need to enable the location\n Go to Settings > Privacy > eMASA TAP > allow location permission'**
  String get you_have_denied_location;

  /// No description provided for @total_price.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get total_price;

  /// No description provided for @are_you_sure_you_want_to_delete_this_account.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to Delete this account?'**
  String get are_you_sure_you_want_to_delete_this_account;

  /// No description provided for @do_you_want_to_be_unlike_this_user.
  ///
  /// In en, this message translates to:
  /// **'Do you want to be unlike this user?'**
  String get do_you_want_to_be_unlike_this_user;

  /// No description provided for @check_your_internet_connection_and_try_again.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again !'**
  String get check_your_internet_connection_and_try_again;

  /// No description provided for @location_permission_is_mandatory.
  ///
  /// In en, this message translates to:
  /// **'Location permission is mandatory for Use this app features '**
  String get location_permission_is_mandatory;

  /// No description provided for @crop_your_image.
  ///
  /// In en, this message translates to:
  /// **'Crop your image'**
  String get crop_your_image;

  /// No description provided for @biometric_not_set_up.
  ///
  /// In en, this message translates to:
  /// **'Biometric not set up\nPlease lock your device with face/pattern/fingerprint first.'**
  String get biometric_not_set_up;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'da',
        'de',
        'en',
        'es',
        'fa',
        'fr',
        'hi',
        'it',
        'ja',
        'nb',
        'nl',
        'pl',
        'ru',
        'sv',
        'tr',
        'uk',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
