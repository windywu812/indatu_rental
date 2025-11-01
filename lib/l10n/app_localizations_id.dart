// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get greeting => 'Selamat Datang';

  @override
  String get bookNow => 'Pesan Sekarang';

  @override
  String get cancel => 'Batal';

  @override
  String get login => 'Masuk';

  @override
  String get register => 'Daftar';

  @override
  String get setting => 'Pengaturan';

  @override
  String get date => 'Tanggal';

  @override
  String get changeLanguage => 'Ganti Bahasa';

  @override
  String get welcomeBack => 'Selamat Datang Kembali!';

  @override
  String get createAccount => 'Buat Akun';

  @override
  String get email => 'Email';

  @override
  String get password => 'Kata Sandi';

  @override
  String get personal => 'Pribadi';

  @override
  String get business => 'Bisnis';

  @override
  String get editProfileTitle => 'Edit Profil';

  @override
  String get editProfileSubtitle => 'Perbarui informasi profil Anda';

  @override
  String get fullName => 'Nama Lengkap';

  @override
  String get placeOfBirth => 'Tempat Lahir';

  @override
  String get dateOfBirth => 'Tanggal Lahir';

  @override
  String get phoneNumber => 'Nomor Telepon';

  @override
  String get updateProfile => 'Perbarui Profil';

  @override
  String get companyName => 'Nama Perusahaan';

  @override
  String get emailRequired => 'Email diperlukan';

  @override
  String get passwordMinLength => 'Kata sandi minimal 6 karakter';

  @override
  String get invalidEmailPassword => 'Email atau kata sandi tidak valid!';

  @override
  String get accountCreated =>
      'Akun berhasil dibuat! Periksa email Anda untuk verifikasi.';

  @override
  String get userCreationFailed => 'Pembuatan akun gagal.';

  @override
  String unexpectedError(String error) {
    return 'Terjadi kesalahan tak terduga: $error';
  }

  @override
  String get dontHaveAccount => 'Belum punya akun? Daftar';

  @override
  String get alreadyHaveAccount => 'Sudah punya akun? Masuk';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get english => 'English';

  @override
  String get signInToContinue => 'Masuk untuk melanjutkan ke Indatu Rental';

  @override
  String get createAccountToGetStarted => 'Buat akun Anda untuk memulai';

  @override
  String fieldRequired(String field) {
    return '$field wajib diisi';
  }

  @override
  String get personalAccount => 'Akun Personal';

  @override
  String get businessAccount => 'Akun Bisnis';

  @override
  String get userAccount => 'Akun Pengguna';

  @override
  String get appTitle => 'Indatu Rental';

  @override
  String get profile => 'Profil';

  @override
  String get rental => 'Rental';

  @override
  String get order => 'Pesanan';

  @override
  String get carList => 'Daftar Mobil';

  @override
  String get bookingList => 'Daftar Booking';

  @override
  String get filterCars => 'Filter Mobil';

  @override
  String get all => 'Semua';

  @override
  String get fuelConsumption => 'Konsumsi BBM';

  @override
  String get capacity => 'Kapasitas';

  @override
  String get passengerCount => 'Jumlah Penumpang';

  @override
  String get rentalPrice => 'Harga Sewa';

  @override
  String get resetAllFilters => 'Reset Semua Filter';

  @override
  String get noCarData => 'Tidak ada data mobil';

  @override
  String get availableForRent => 'Tersedia untuk disewa';

  @override
  String get booked => 'Dipesan';

  @override
  String get completed => 'Selesai';

  @override
  String get cancelled => 'Dibatalkan';

  @override
  String get finished => 'Selesai';

  @override
  String get pending => 'Menunggu';

  @override
  String get noBookingData => 'Tidak ada data booking';

  @override
  String get noBookingsForFilter => 'Tidak ada booking untuk filter ini';

  @override
  String get withDriver => 'Dengan Sopir';

  @override
  String get selfDriving => 'Sopir Sendiri';

  @override
  String get bookingDetails => 'Detail Booking';

  @override
  String get bookingInformation => 'Informasi Booking';

  @override
  String get bookingDate => 'Tanggal Booking';

  @override
  String get status => 'Status';

  @override
  String get cancelBooking => 'Batalkan Booking';

  @override
  String get finish => 'Selesai';

  @override
  String get confirmCancelBooking => 'Konfirmasi Batalkan Booking';

  @override
  String get areYouSureCancelBooking =>
      'Apakah Anda yakin ingin membatalkan booking ini?';

  @override
  String get no => 'Tidak';

  @override
  String get yes => 'Ya';

  @override
  String get bookingFinishedSuccessfully => 'Booking berhasil diselesaikan';

  @override
  String get bookingCancelledSuccessfully => 'Booking berhasil dibatalkan';

  @override
  String failedToFinishBooking(String error) {
    return 'Gagal menyelesaikan booking: $error';
  }

  @override
  String failedToCancelBooking(String error) {
    return 'Gagal membatalkan booking: $error';
  }

  @override
  String failedToFetchBookings(String error) {
    return 'Gagal mengambil data booking: $error';
  }

  @override
  String failedToLoadCars(String error) {
    return 'Gagal memuat data mobil: $error';
  }

  @override
  String get pleaseSelectDate => 'Pilih tanggal untuk booking mobil';

  @override
  String get pleaseEnterPhoneNumber => 'Masukkan nomor telepon';

  @override
  String get pleaseEnterValidPhoneNumber =>
      'Masukkan nomor telepon yang valid (minimal 11 digit, dimulai dengan 08)';

  @override
  String carAlreadyBookedOn(String date) {
    return 'Mobil sudah dipesan pada tanggal $date';
  }

  @override
  String get carBookedSuccessfully => 'Mobil berhasil dipesan!';

  @override
  String get selectBookingDate => 'Pilih Tanggal Booking';

  @override
  String get includeDriver => 'Termasuk Sopir';

  @override
  String get professionalDriverIncluded => 'Sopir profesional disertakan';

  @override
  String get selfDrivingRental => 'Rental dengan sopir sendiri';

  @override
  String get bookCar => 'Pesan Mobil';

  @override
  String get about => 'Tentang';

  @override
  String get appVersionAndInformation => 'Versi aplikasi dan informasi';

  @override
  String get logout => 'Keluar';

  @override
  String get signOutFromAccount => 'Keluar dari akun Anda';

  @override
  String get adminLogin => 'Login Admin';

  @override
  String get signInToAccessAdminFeatures => 'Masuk untuk mengakses fitur admin';

  @override
  String get language => 'Bahasa';

  @override
  String get choosePreferredLanguage => 'Pilih bahasa yang diinginkan';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String languageChangedTo(String language) {
    return 'Bahasa berubah ke $language';
  }

  @override
  String get aboutIndatuRental => 'Tentang Indatu Rental';

  @override
  String get indatuRentalApp => 'Aplikasi Indatu Rental';

  @override
  String get version => 'Versi: 1.0.0';

  @override
  String get appDescription =>
      'Aplikasi rental mobil modern yang dibuat dengan Flutter.';

  @override
  String get ok => 'OK';

  @override
  String get areYouSureLogout => 'Apakah Anda yakin ingin keluar?';

  @override
  String get successfullyLoggedIn => 'Berhasil masuk!';

  @override
  String loginError(String error) {
    return 'Error login: $error';
  }

  @override
  String get successfullyLoggedOut => 'Berhasil keluar!';

  @override
  String get noEmail => 'Tidak Ada Email';

  @override
  String get loginAsAdmin => 'Masuk sebagai Admin';

  @override
  String get editCar => 'Edit Mobil';

  @override
  String get carName => 'Nama Mobil';

  @override
  String get maxPassengers => 'Maksimal Penumpang';

  @override
  String get bbmConsumption => 'Konsumsi BBM';

  @override
  String get priceRange => 'Rentang Harga';

  @override
  String get pickImage => 'Pilih Gambar';

  @override
  String get update => 'Perbarui';

  @override
  String get confirmDelete => 'Konfirmasi Hapus';

  @override
  String get delete => 'Hapus';

  @override
  String get carDeletedSuccessfully => 'Mobil berhasil dihapus!';

  @override
  String errorDeletingCar(String error) {
    return 'Error menghapus mobil: $error';
  }

  @override
  String get carUpdatedSuccessfully => 'Mobil berhasil diperbarui!';

  @override
  String uploadError(String error) {
    return 'Error Upload: $error';
  }

  @override
  String error(String error) {
    return 'Error: $error';
  }

  @override
  String get carRanking => 'Ranking Mobil';

  @override
  String get fuelConsumptionUnder10 => '< 10km/L';

  @override
  String get fuelConsumption10to20 => '10 - 20km/L';

  @override
  String get fuelConsumptionOver20 => '> 20km/L';

  @override
  String get priceRange200 => 'Rp 200.000/hari';

  @override
  String get priceRange350 => 'Rp 350.000/hari';

  @override
  String get priceRange500 => 'Rp 500.000/hari';

  @override
  String get priceRange750 => 'Rp 750.000/hari';

  @override
  String get fourPeople => '4 orang';

  @override
  String get sixPeople => '6 orang';

  @override
  String get eightPeople => '8 orang';

  @override
  String get twelvePeople => '12 orang';

  @override
  String get perDay => '/hari';

  @override
  String get people => 'orang';

  @override
  String failedToLoadCards(String error) {
    return 'Gagal memuat kartu: $error';
  }
}
