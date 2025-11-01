import 'package:flutter/material.dart';
import 'package:indatu_rental/Service/car_service.dart';
import 'package:indatu_rental/ranking/saw_service.dart';

class CarRankingPage extends StatefulWidget {
  const CarRankingPage({super.key});

  @override
  _CarRankingState createState() => _CarRankingState();
}

class _CarRankingState extends State<CarRankingPage> {
  final _carService = CarService();
  final _sawService = SawService();
  List<Map<String, dynamic>> rankedCars = [];

  @override
  void initState() {
    super.initState();
    _fetchCards();
  }

  Future<void> _fetchCards() async {
    try {
      final cars = await _carService.get();
      setState(() {
        rankedCars = _sawService.rankCars(cars);
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load cards: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ranking mobil"),
      ),
      body: ListView.builder(
        itemCount: rankedCars.length,
        itemBuilder: (context, index) {
          var car = rankedCars[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                car['name'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Skor: ${car['score'].toStringAsFixed(2)}",
                  ),
                  Text(
                    "Normalisasi Muatan: ${car['normC1'].toStringAsFixed(2)}",
                  ),
                  Text(
                    "Normalisasi Performa: ${car['normC2'].toStringAsFixed(2)}",
                  ),
                  Text(
                    "Normalisasi Harga Sewa: ${car['normC3'].toStringAsFixed(2)}",
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
