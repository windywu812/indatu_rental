import 'package:indatu_rental/Service/car_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class BookingModel {
  final String id;
  final String phoneNumber;
  final String bookedDate;
  final String status;
  final bool includeDriver;
  final CarModel car;

  BookingModel({
    required this.id,
    required this.phoneNumber,
    required this.bookedDate,
    required this.status,
    required this.includeDriver,
    required this.car,
  });

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id']?.toString() ?? '',
      phoneNumber: map['phone_number']?.toString() ?? '',
      bookedDate: map['booked_date']?.toString() ?? '',
      status: map['status']?.toString() ?? 'pending',
      includeDriver: map['include_driver'] == true,
      car: CarModel.fromMap(map['cars'] ?? {}),
    );
  }
}

class BookingService {
  final _bookingTable = Supabase.instance.client.from("bookings");
  final _carTable = Supabase.instance.client.from("cars");

  // Ambil semua booking dari Supabase (menggunakan join ke tabel cars)
  Future<List<BookingModel>> getAllBookings() async {
    final userId = Supabase.instance.client.auth.currentUser?.id ?? 0;
    final response = await _bookingTable
        .select('*, cars(*)')
        .eq('user_id', userId)
        .order('booked_date', ascending: false);
    return response.map((data) => BookingModel.fromMap(data)).toList();
  } // ✅ tambahkan ini untuk mengakhiri fungsi

  // Buat booking baru (dengan validasi & update booked_dates)
  Future<void> createBooking(
    String carID,
    String bookedDate,
    bool includeDriver,
  ) async {
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id ?? 0;

      final carResponse = await _carTable
          .select()
          .eq('id', carID)
          .maybeSingle();

      if (carResponse == null) {
        throw Exception('Mobil tidak ditemukan');
      }
      final List<String> bookedDates = List<String>.from(
        carResponse['booked_dates'] ?? [],
      );

      if (bookedDates.contains(bookedDate)) {
        throw Exception('Mobil sudah dibooking pada tanggal tersebut');
      }

      bookedDates.add(bookedDate);

      await _carTable.update({'booked_dates': bookedDates}).eq('id', carID);

      final now = DateTime.now().toUtc().toIso8601String();

      await _bookingTable.insert({
        'id': const Uuid().v4(),
        'car_id': carID,
        'booked_date': bookedDate,
        'status': 'booked',
        'include_driver': includeDriver,
        'user_id': userId,
        'created_at': now,
        'updated_at': now,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteBooking(BookingModel booking) async {
    final List<String> bookedDates = List<String>.from(booking.car.bookedDates);
    bookedDates.remove(booking.bookedDate);

    await _carTable
        .update({'booked_dates': bookedDates})
        .eq('id', booking.car.id);

    final now = DateTime.now().toUtc().toIso8601String();
    await _bookingTable
        .update({'status': 'cancelled', 'updated_at': now})
        .eq('id', booking.id);
  }

  Future<void> finishBooking(BookingModel booking) async {
    final now = DateTime.now().toUtc().toIso8601String();
    await _bookingTable
        .update({'status': 'completed', 'updated_at': now})
        .eq('id', booking.id);
  }
}
