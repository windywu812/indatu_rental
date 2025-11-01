// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get greeting => 'Welcome';

  @override
  String get bookNow => 'Book Now';

  @override
  String get cancel => 'Cancel';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get setting => 'Setting';

  @override
  String get date => 'Date';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get createAccount => 'Create Account';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get personal => 'Personal';

  @override
  String get business => 'Business';

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get editProfileSubtitle => 'Update your profile information';

  @override
  String get fullName => 'Full Name';

  @override
  String get placeOfBirth => 'Place of Birth';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get updateProfile => 'Update Profile';

  @override
  String get companyName => 'Company Name';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get invalidEmailPassword => 'Invalid email or password!';

  @override
  String get accountCreated =>
      'Account created! Check your email for verification.';

  @override
  String get userCreationFailed => 'User creation failed.';

  @override
  String unexpectedError(String error) {
    return 'An unexpected error occurred: $error';
  }

  @override
  String get dontHaveAccount => 'Don\'t have an account? Register';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get english => 'English';

  @override
  String get signInToContinue => 'Sign in to continue to Indatu Rental';

  @override
  String get createAccountToGetStarted => 'Create your account to get started';

  @override
  String fieldRequired(String field) {
    return '$field is required';
  }

  @override
  String get personalAccount => 'Personal Account';

  @override
  String get businessAccount => 'Business Account';

  @override
  String get userAccount => 'User Account';

  @override
  String get appTitle => 'Indatu Rental';

  @override
  String get profile => 'Profile';

  @override
  String get rental => 'Rental';

  @override
  String get order => 'Order';

  @override
  String get carList => 'Car List';

  @override
  String get bookingList => 'Booking List';

  @override
  String get filterCars => 'Filter Cars';

  @override
  String get all => 'All';

  @override
  String get fuelConsumption => 'Fuel Consumption';

  @override
  String get capacity => 'Capacity';

  @override
  String get passengerCount => 'Passenger Count';

  @override
  String get rentalPrice => 'Rental Price';

  @override
  String get resetAllFilters => 'Reset All Filters';

  @override
  String get noCarData => 'No car data';

  @override
  String get availableForRent => 'Available for rent';

  @override
  String get booked => 'Booked';

  @override
  String get completed => 'Completed';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get finished => 'Finished';

  @override
  String get pending => 'Pending';

  @override
  String get noBookingData => 'No booking data';

  @override
  String get noBookingsForFilter => 'No bookings found for this filter';

  @override
  String get withDriver => 'With Driver';

  @override
  String get selfDriving => 'Self Driving';

  @override
  String get bookingDetails => 'Booking Details';

  @override
  String get bookingInformation => 'Booking Information';

  @override
  String get bookingDate => 'Booking Date';

  @override
  String get status => 'Status';

  @override
  String get cancelBooking => 'Cancel Booking';

  @override
  String get finish => 'Finish';

  @override
  String get confirmCancelBooking => 'Confirm Cancel Booking';

  @override
  String get areYouSureCancelBooking =>
      'Are you sure you want to cancel this booking?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get bookingFinishedSuccessfully => 'Booking finished successfully';

  @override
  String get bookingCancelledSuccessfully => 'Booking cancelled successfully';

  @override
  String failedToFinishBooking(String error) {
    return 'Failed to finish booking: $error';
  }

  @override
  String failedToCancelBooking(String error) {
    return 'Failed to cancel booking: $error';
  }

  @override
  String failedToFetchBookings(String error) {
    return 'Failed to fetch bookings: $error';
  }

  @override
  String failedToLoadCars(String error) {
    return 'Failed to load cars: $error';
  }

  @override
  String get pleaseSelectDate => 'Please select a date to book the car';

  @override
  String get pleaseEnterPhoneNumber => 'Please enter a phone number';

  @override
  String get pleaseEnterValidPhoneNumber =>
      'Please enter a valid phone number (minimum 11 digits, starts with 08)';

  @override
  String carAlreadyBookedOn(String date) {
    return 'The car is already booked on $date';
  }

  @override
  String get carBookedSuccessfully => 'Car booked successfully!';

  @override
  String get selectBookingDate => 'Select Booking Date';

  @override
  String get includeDriver => 'Include Driver';

  @override
  String get professionalDriverIncluded => 'Professional driver included';

  @override
  String get selfDrivingRental => 'Self-driving rental';

  @override
  String get bookCar => 'Book Car';

  @override
  String get about => 'About';

  @override
  String get appVersionAndInformation => 'App version and information';

  @override
  String get logout => 'Logout';

  @override
  String get signOutFromAccount => 'Sign out from your account';

  @override
  String get adminLogin => 'Admin Login';

  @override
  String get signInToAccessAdminFeatures => 'Sign in to access admin features';

  @override
  String get language => 'Language';

  @override
  String get choosePreferredLanguage => 'Choose your preferred language';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String languageChangedTo(String language) {
    return 'Language changed to $language';
  }

  @override
  String get aboutIndatuRental => 'About Indatu Rental';

  @override
  String get indatuRentalApp => 'Indatu Rental App';

  @override
  String get version => 'Version: 1.0.0';

  @override
  String get appDescription =>
      'A modern car rental application built with Flutter.';

  @override
  String get ok => 'OK';

  @override
  String get areYouSureLogout => 'Are you sure you want to logout?';

  @override
  String get successfullyLoggedIn => 'Successfully logged in!';

  @override
  String loginError(String error) {
    return 'Login error: $error';
  }

  @override
  String get successfullyLoggedOut => 'Successfully logged out!';

  @override
  String get noEmail => 'No Email';

  @override
  String get loginAsAdmin => 'Login as Admin';

  @override
  String get editCar => 'Edit Car';

  @override
  String get carName => 'Car Name';

  @override
  String get maxPassengers => 'Max Passengers';

  @override
  String get bbmConsumption => 'BBM Consumption';

  @override
  String get priceRange => 'Price Range';

  @override
  String get pickImage => 'Pick Image';

  @override
  String get update => 'Update';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String get delete => 'Delete';

  @override
  String get carDeletedSuccessfully => 'Car deleted successfully!';

  @override
  String errorDeletingCar(String error) {
    return 'Error deleting car: $error';
  }

  @override
  String get carUpdatedSuccessfully => 'Car updated successfully!';

  @override
  String uploadError(String error) {
    return 'Upload Error: $error';
  }

  @override
  String error(String error) {
    return 'Error: $error';
  }

  @override
  String get carRanking => 'Car Ranking';

  @override
  String get fuelConsumptionUnder10 => '< 10km/L';

  @override
  String get fuelConsumption10to20 => '10 - 20km/L';

  @override
  String get fuelConsumptionOver20 => '> 20km/L';

  @override
  String get priceRange200 => 'Rp 200,000/day';

  @override
  String get priceRange350 => 'Rp 350,000/day';

  @override
  String get priceRange500 => 'Rp 500,000/day';

  @override
  String get priceRange750 => 'Rp 750,000/day';

  @override
  String get fourPeople => '4 people';

  @override
  String get sixPeople => '6 people';

  @override
  String get eightPeople => '8 people';

  @override
  String get twelvePeople => '12 people';

  @override
  String get perDay => '/day';

  @override
  String get people => 'people';

  @override
  String failedToLoadCards(String error) {
    return 'Failed to load cards: $error';
  }
}
