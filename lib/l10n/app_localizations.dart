import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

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
    Locale('id'),
  ];

  /// Welcome greeting text
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get greeting;

  /// Book now button text
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Login button text
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Register button text
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Setting menu text
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// Date label
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Change language option
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// Welcome back text for login
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// Create account text for registration
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Personal account type
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// Business account type
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// Edit profile page title
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// Profile update information text
  ///
  /// In en, this message translates to:
  /// **'Update your profile information'**
  String get editProfileSubtitle;

  /// Full name field label
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// Place of birth field label
  ///
  /// In en, this message translates to:
  /// **'Place of Birth'**
  String get placeOfBirth;

  /// Date of birth field label
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// Phone number field label
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Update profile button text
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateProfile;

  /// Company name field label
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get companyName;

  /// Email validation error message
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// Password validation error message
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// Login error message
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password!'**
  String get invalidEmailPassword;

  /// Account creation success message
  ///
  /// In en, this message translates to:
  /// **'Account created! Check your email for verification.'**
  String get accountCreated;

  /// Account creation failure message
  ///
  /// In en, this message translates to:
  /// **'User creation failed.'**
  String get userCreationFailed;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred: {error}'**
  String unexpectedError(String error);

  /// Text to prompt registration
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get dontHaveAccount;

  /// Text to prompt login
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccount;

  /// Indonesian language option
  ///
  /// In en, this message translates to:
  /// **'Indonesia'**
  String get indonesia;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Login subtitle text
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to Indatu Rental'**
  String get signInToContinue;

  /// Registration subtitle text
  ///
  /// In en, this message translates to:
  /// **'Create your account to get started'**
  String get createAccountToGetStarted;

  /// Generic required field validation message
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String fieldRequired(String field);

  /// Personal account type label
  ///
  /// In en, this message translates to:
  /// **'Personal Account'**
  String get personalAccount;

  /// Business account type label
  ///
  /// In en, this message translates to:
  /// **'Business Account'**
  String get businessAccount;

  /// Generic user account label
  ///
  /// In en, this message translates to:
  /// **'User Account'**
  String get userAccount;

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Indatu Rental'**
  String get appTitle;

  /// Profile page title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Rental tab label
  ///
  /// In en, this message translates to:
  /// **'Rental'**
  String get rental;

  /// Order tab label
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// Car list page title
  ///
  /// In en, this message translates to:
  /// **'Car List'**
  String get carList;

  /// Booking list page title
  ///
  /// In en, this message translates to:
  /// **'Booking List'**
  String get bookingList;

  /// Filter cars button text
  ///
  /// In en, this message translates to:
  /// **'Filter Cars'**
  String get filterCars;

  /// All filter option
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Fuel consumption label
  ///
  /// In en, this message translates to:
  /// **'Fuel Consumption'**
  String get fuelConsumption;

  /// Capacity label
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// Passenger count label
  ///
  /// In en, this message translates to:
  /// **'Passenger Count'**
  String get passengerCount;

  /// Rental price label
  ///
  /// In en, this message translates to:
  /// **'Rental Price'**
  String get rentalPrice;

  /// Reset filters button text
  ///
  /// In en, this message translates to:
  /// **'Reset All Filters'**
  String get resetAllFilters;

  /// No car data message
  ///
  /// In en, this message translates to:
  /// **'No car data'**
  String get noCarData;

  /// Available for rent status
  ///
  /// In en, this message translates to:
  /// **'Available for rent'**
  String get availableForRent;

  /// Booked status
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get booked;

  /// Completed status
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Cancelled status
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// Finished status
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// Pending status
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No booking data message
  ///
  /// In en, this message translates to:
  /// **'No booking data'**
  String get noBookingData;

  /// No bookings for filter message
  ///
  /// In en, this message translates to:
  /// **'No bookings found for this filter'**
  String get noBookingsForFilter;

  /// With driver option
  ///
  /// In en, this message translates to:
  /// **'With Driver'**
  String get withDriver;

  /// Self driving option
  ///
  /// In en, this message translates to:
  /// **'Self Driving'**
  String get selfDriving;

  /// Booking details page title
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetails;

  /// Booking information section title
  ///
  /// In en, this message translates to:
  /// **'Booking Information'**
  String get bookingInformation;

  /// Booking date label
  ///
  /// In en, this message translates to:
  /// **'Booking Date'**
  String get bookingDate;

  /// Status label
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// Cancel booking button text
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get cancelBooking;

  /// Finish button text
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// Cancel booking confirmation title
  ///
  /// In en, this message translates to:
  /// **'Confirm Cancel Booking'**
  String get confirmCancelBooking;

  /// Cancel booking confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this booking?'**
  String get areYouSureCancelBooking;

  /// No button text
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Yes button text
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// Booking finish success message
  ///
  /// In en, this message translates to:
  /// **'Booking finished successfully'**
  String get bookingFinishedSuccessfully;

  /// Booking cancel success message
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled successfully'**
  String get bookingCancelledSuccessfully;

  /// Booking finish error message
  ///
  /// In en, this message translates to:
  /// **'Failed to finish booking: {error}'**
  String failedToFinishBooking(String error);

  /// Booking cancel error message
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel booking: {error}'**
  String failedToCancelBooking(String error);

  /// Fetch bookings error message
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch bookings: {error}'**
  String failedToFetchBookings(String error);

  /// Load cars error message
  ///
  /// In en, this message translates to:
  /// **'Failed to load cars: {error}'**
  String failedToLoadCars(String error);

  /// Select date validation message
  ///
  /// In en, this message translates to:
  /// **'Please select a date to book the car'**
  String get pleaseSelectDate;

  /// Enter phone number validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get pleaseEnterPhoneNumber;

  /// Valid phone number validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number (minimum 11 digits, starts with 08)'**
  String get pleaseEnterValidPhoneNumber;

  /// Car already booked error message
  ///
  /// In en, this message translates to:
  /// **'The car is already booked on {date}'**
  String carAlreadyBookedOn(String date);

  /// Car booking success message
  ///
  /// In en, this message translates to:
  /// **'Car booked successfully!'**
  String get carBookedSuccessfully;

  /// Select booking date label
  ///
  /// In en, this message translates to:
  /// **'Select Booking Date'**
  String get selectBookingDate;

  /// Include driver option
  ///
  /// In en, this message translates to:
  /// **'Include Driver'**
  String get includeDriver;

  /// Professional driver included description
  ///
  /// In en, this message translates to:
  /// **'Professional driver included'**
  String get professionalDriverIncluded;

  /// Self-driving rental description
  ///
  /// In en, this message translates to:
  /// **'Self-driving rental'**
  String get selfDrivingRental;

  /// Book car button text
  ///
  /// In en, this message translates to:
  /// **'Book Car'**
  String get bookCar;

  /// About menu item
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// About menu description
  ///
  /// In en, this message translates to:
  /// **'App version and information'**
  String get appVersionAndInformation;

  /// Logout menu item
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Logout menu description
  ///
  /// In en, this message translates to:
  /// **'Sign out from your account'**
  String get signOutFromAccount;

  /// Admin login title
  ///
  /// In en, this message translates to:
  /// **'Admin Login'**
  String get adminLogin;

  /// Admin login description
  ///
  /// In en, this message translates to:
  /// **'Sign in to access admin features'**
  String get signInToAccessAdminFeatures;

  /// Language menu item
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Language menu description
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get choosePreferredLanguage;

  /// Select language dialog title
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// Language change success message
  ///
  /// In en, this message translates to:
  /// **'Language changed to {language}'**
  String languageChangedTo(String language);

  /// About dialog title
  ///
  /// In en, this message translates to:
  /// **'About Indatu Rental'**
  String get aboutIndatuRental;

  /// App name in about dialog
  ///
  /// In en, this message translates to:
  /// **'Indatu Rental App'**
  String get indatuRentalApp;

  /// App version text
  ///
  /// In en, this message translates to:
  /// **'Version: 1.0.0'**
  String get version;

  /// App description text
  ///
  /// In en, this message translates to:
  /// **'A modern car rental application built with Flutter.'**
  String get appDescription;

  /// OK button text
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Logout confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureLogout;

  /// Login success message
  ///
  /// In en, this message translates to:
  /// **'Successfully logged in!'**
  String get successfullyLoggedIn;

  /// Login error message
  ///
  /// In en, this message translates to:
  /// **'Login error: {error}'**
  String loginError(String error);

  /// Logout success message
  ///
  /// In en, this message translates to:
  /// **'Successfully logged out!'**
  String get successfullyLoggedOut;

  /// No email placeholder text
  ///
  /// In en, this message translates to:
  /// **'No Email'**
  String get noEmail;

  /// Login as admin button text
  ///
  /// In en, this message translates to:
  /// **'Login as Admin'**
  String get loginAsAdmin;

  /// Edit car page title
  ///
  /// In en, this message translates to:
  /// **'Edit Car'**
  String get editCar;

  /// Car name field label
  ///
  /// In en, this message translates to:
  /// **'Car Name'**
  String get carName;

  /// Max passengers field label
  ///
  /// In en, this message translates to:
  /// **'Max Passengers'**
  String get maxPassengers;

  /// BBM consumption field label
  ///
  /// In en, this message translates to:
  /// **'BBM Consumption'**
  String get bbmConsumption;

  /// Price range field label
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRange;

  /// Pick image button text
  ///
  /// In en, this message translates to:
  /// **'Pick Image'**
  String get pickImage;

  /// Update button text
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// Delete confirmation title
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDelete;

  /// Delete button text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Car delete success message
  ///
  /// In en, this message translates to:
  /// **'Car deleted successfully!'**
  String get carDeletedSuccessfully;

  /// Car delete error message
  ///
  /// In en, this message translates to:
  /// **'Error deleting car: {error}'**
  String errorDeletingCar(String error);

  /// Car update success message
  ///
  /// In en, this message translates to:
  /// **'Car updated successfully!'**
  String get carUpdatedSuccessfully;

  /// Upload error message
  ///
  /// In en, this message translates to:
  /// **'Upload Error: {error}'**
  String uploadError(String error);

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String error(String error);

  /// Car ranking page title
  ///
  /// In en, this message translates to:
  /// **'Car Ranking'**
  String get carRanking;

  /// Fuel consumption under 10 km/L
  ///
  /// In en, this message translates to:
  /// **'< 10km/L'**
  String get fuelConsumptionUnder10;

  /// Fuel consumption 10 to 20 km/L
  ///
  /// In en, this message translates to:
  /// **'10 - 20km/L'**
  String get fuelConsumption10to20;

  /// Fuel consumption over 20 km/L
  ///
  /// In en, this message translates to:
  /// **'> 20km/L'**
  String get fuelConsumptionOver20;

  /// Price range 200k per day
  ///
  /// In en, this message translates to:
  /// **'Rp 200,000/day'**
  String get priceRange200;

  /// Price range 350k per day
  ///
  /// In en, this message translates to:
  /// **'Rp 350,000/day'**
  String get priceRange350;

  /// Price range 500k per day
  ///
  /// In en, this message translates to:
  /// **'Rp 500,000/day'**
  String get priceRange500;

  /// Price range 750k per day
  ///
  /// In en, this message translates to:
  /// **'Rp 750,000/day'**
  String get priceRange750;

  /// Four people capacity
  ///
  /// In en, this message translates to:
  /// **'4 people'**
  String get fourPeople;

  /// Six people capacity
  ///
  /// In en, this message translates to:
  /// **'6 people'**
  String get sixPeople;

  /// Eight people capacity
  ///
  /// In en, this message translates to:
  /// **'8 people'**
  String get eightPeople;

  /// Twelve people capacity
  ///
  /// In en, this message translates to:
  /// **'12 people'**
  String get twelvePeople;

  /// Per day suffix
  ///
  /// In en, this message translates to:
  /// **'/day'**
  String get perDay;

  /// People suffix
  ///
  /// In en, this message translates to:
  /// **'people'**
  String get people;

  /// Failed to load cards error message
  ///
  /// In en, this message translates to:
  /// **'Failed to load cards: {error}'**
  String failedToLoadCards(String error);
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
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
