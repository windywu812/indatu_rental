import 'package:indatu_rental/Service/car_service.dart';

class SawService {
  // Bobot Kriteria
  final List<double> weights = [4.0, 3.0, 5.0]; // Bobot untuk C1, C2, C3

  // Konversi kapasitas ke bobot
  int convertCapacityToWeight(int capacity) {
    switch (capacity) {
      case 12:
        return 4;
      case 8:
        return 3;
      case 6:
        return 2;
      case 4:
        return 1;
      default:
        return 0;
    }
  }

  // Konversi performa ke bobot
  int convertFuelEfficiencyToWeight(double efficiency) {
    if (efficiency > 20.0) return 3;
    if (efficiency > 10 && efficiency <= 20) return 2;
    if (efficiency <= 10) return 1;
    return 0;
  }

  // Konversi harga sewa ke bobot
  int convertRentalPriceToWeight(int price) {
    switch (price) {
      case 200000:
        return 1; // Terbaik untuk harga terendah
      case 350000:
        return 2;
      case 500000:
        return 3;
      case 750000:
        return 4;
      default:
        return 0;
    }
  }

  // Normalisasi untuk Benefit (C1, C2) dan Cost (C3)
  double normalize(double value, double min, double max, String type) {
    if (type == 'benefit') {
      // Untuk benefit (kriteria yang lebih besar lebih baik), kita bagi nilai alternatif dengan nilai maksimum
      return value / max;
    } else {
      // Untuk cost (kriteria yang lebih kecil lebih baik), kita bagi nilai minimum dengan nilai alternatif
      return min / value;
    }
  }

  // Menghitung nilai SAW untuk setiap mobil
  double calculateSaw(CarModel car) {
    // Konversi kriteria ke bobot
    int capacityWeight = convertCapacityToWeight(car.maxPassengers);
    int efficiencyWeight = convertFuelEfficiencyToWeight(car.bbmConsumption);
    int priceWeight = convertRentalPriceToWeight(car.price);

    // Normalisasi dengan rentang bobot (0 - 4 untuk kapasitas, 0 - 3 untuk performa, dll)
    double normC1 = normalize(capacityWeight.toDouble(), 1.0, 4.0, 'benefit');
    double normC2 = normalize(efficiencyWeight.toDouble(), 1.0, 3.0, 'benefit');
    double normC3 = normalize(priceWeight.toDouble(), 1.0, 4.0, 'cost');

    // Menghitung skor SAW
    double score =
        (normC1 * weights[0]) + (normC2 * weights[1]) + (normC3 * weights[2]);

    return score;
  }

  // Proses untuk mendapatkan urutan mobil terbaik
  List<Map<String, dynamic>> rankCars(List<CarModel> cars) {
    List<int> capacities =
        cars.map((car) => convertCapacityToWeight(car.maxPassengers)).toList();
    List<int> efficiencies = cars
        .map((car) => convertFuelEfficiencyToWeight(car.bbmConsumption))
        .toList();
    List<int> prices =
        cars.map((car) => convertRentalPriceToWeight(car.price)).toList();

    List<Map<String, dynamic>> carScores = cars.map((car) {
      double normC1 = normalize(
          convertCapacityToWeight(car.maxPassengers).toDouble(),
          capacities.reduce((a, b) => a < b ? a : b).toDouble(),
          capacities.reduce((a, b) => a > b ? a : b).toDouble(),
          'benefit');
      double normC2 = normalize(
          convertFuelEfficiencyToWeight(car.bbmConsumption).toDouble(),
          efficiencies.reduce((a, b) => a < b ? a : b).toDouble(),
          efficiencies.reduce((a, b) => a > b ? a : b).toDouble(),
          'benefit');
      double normC3 = normalize(
          convertRentalPriceToWeight(car.price).toDouble(),
          prices.reduce((a, b) => a < b ? a : b).toDouble(),
          prices.reduce((a, b) => a > b ? a : b).toDouble(),
          'cost');
      double score = calculateSaw(car);
      return {
        'name': car.name,
        'score': score,
        'normC1': normC1,
        'normC2': normC2,
        'normC3': normC3,
      };
    }).toList();

    carScores.sort((a, b) => b['score'].compareTo(a['score']));

    return carScores;
  }
}
