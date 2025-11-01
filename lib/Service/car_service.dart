
import 'package:supabase_flutter/supabase_flutter.dart';

class CarModel {
  final String id;
  final String name;
  final int maxPassengers;
  final double bbmConsumption;
  final int price;
  final List<String> imageURLs;
  final List<String> bookedDates;

  CarModel({
    required this.id,
    required this.name,
    required this.maxPassengers,
    required this.bbmConsumption,
    required this.price,
    required this.imageURLs,
    required this.bookedDates,
  });

  factory CarModel.fromMap(Map<String, dynamic> data) {
    return CarModel(
      id: data['id']?.toString() ?? '',
      name: data['name'] ?? '',
      maxPassengers: data['max_passengers'] is int
          ? data['max_passengers']
          : int.tryParse(data['max_passengers']?.toString() ?? '0') ?? 0,
      bbmConsumption: (data['bbm_consumption'] ?? 0.0).toDouble(),
      price: data['price'] is int
          ? data['price']
          : int.tryParse(data['price']?.toString() ?? '0') ?? 0,
      imageURLs: List<String>.from(data['images'] ?? []),
      bookedDates: List<String>.from(data['booked_dates'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'max_passengers': maxPassengers,
      'bbm_consumption': bbmConsumption,
      'price': price,
      'image_urls': imageURLs,
      'booked_dates': bookedDates,
    };
  }
}

class CarService {
  final _supabase = Supabase.instance.client.from("cars");

  Future<List<CarModel>> get({
    String? selectedPrice,
    String? selectedBBM,
    String? selectedPassengers,
  }) async {
    try {
      var query = _supabase.select();

      if (selectedPrice != null) {
        query = query.eq('price', selectedPrice);
      }

      if (selectedPassengers != null) {
        final maxPassengers = int.tryParse(selectedPassengers);
        if (maxPassengers != null) {
          query = query.eq('max_passengers', maxPassengers);
        }
      }

      if (selectedBBM != null && selectedBBM != 'Semua') {
        if (selectedBBM == '< 10km/L') {
          query = query.lte('bbm_consumption', 10);
        } else if (selectedBBM == '10 - 20km/L') {
          query = query.gte('bbm_consumption', 10).lte('bbm_consumption', 20);
        } else if (selectedBBM == '> 20km/L') {
          query = query.gt('bbm_consumption', 20);
        }
      }

      final response = await query;

      print("Response: $response");

      return response.map((data) => CarModel.fromMap(data)).toList();
    } catch (e) {
      print("Error fetching cars: $e");
      rethrow;
    }
  }

  Future<CarModel?> getCarById(String id) async {
    try {
      final response = await _supabase.select().eq('id', id).single();

      return CarModel.fromMap(response);
    } catch (e) {
      return null;
    }
  }

  Future<void> create(CarModel car) async {
    await _supabase.insert(car.toMap());
  }

  Future<void> update(CarModel car) async {
    await _supabase.update(
      {
        'name': car.name,
        'max_passengers': car.maxPassengers,
        'bbm_consumption': car.bbmConsumption,
        'price': car.price,
        'image_urls': car.imageURLs,
        'booked_dates': car.bookedDates,
      },
    ).eq('id', car.id);
  }

  Future<void> delete(String carId) async {
    await _supabase.delete().eq('id', carId);
  }
}
