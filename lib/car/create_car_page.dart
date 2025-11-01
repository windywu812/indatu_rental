import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:indatu_rental/Service/car_service.dart';
import 'package:indatu_rental/car/list_car_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateCarPage extends StatefulWidget {
  final VoidCallback onSuccess;

  const CreateCarPage({super.key, required this.onSuccess});

  @override
  _CreateCarPageState createState() => _CreateCarPageState();
}

class _CreateCarPageState extends State<CreateCarPage> {
  final List<OptionModel> priceOptions = [
    OptionModel(label: "Rp 200.000/hari", value: '200000'),
    OptionModel(label: "Rp 350.000/hari", value: '350000'),
    OptionModel(label: "Rp 500.000/hari", value: '500000'),
    OptionModel(label: "Rp 750.000/hari", value: '750000'),
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bbmConsumptionController = TextEditingController();

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  final CarService _carService = CarService();

  String? _selectedMaxPassengers;
  String? _selectedPrice;

  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImage() async {
    if (_imageFile == null) return null;

    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();
      final supabase = Supabase.instance.client;
      final bucket = supabase.storage.from('images');

      await bucket.upload(fileName, _imageFile!);

      return bucket.getPublicUrl(fileName);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Upload Error: $e')));
      return null;
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final imageUrl = await _uploadImage();
      if (imageUrl == null) return;

      try {
        await _carService.create(
          CarModel(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            name: _nameController.text,
            maxPassengers: int.parse(_selectedMaxPassengers ?? "0"),
            bbmConsumption: double.parse(_bbmConsumptionController.text),
            price: int.parse(_selectedPrice ?? '0'),
            imageURLs: [imageUrl],
            bookedDates: [],
          ),
        );

        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Car added successfully!')));

        widget.onSuccess.call();
        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Car')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Car Name'),
                validator: (value) =>
                    value!.isEmpty ? 'Enter a car name' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _selectedMaxPassengers,
                decoration: const InputDecoration(labelText: 'Max Passengers'),
                items: ['4', '6', '8', '12']
                    .map((passengerCount) => DropdownMenuItem<String>(
                          value: passengerCount,
                          child: Text(passengerCount),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMaxPassengers = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Select max passengers' : null,
              ),
              TextFormField(
                controller: _bbmConsumptionController,
                decoration: const InputDecoration(labelText: 'BBM Consumption'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter BBM consumption' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _selectedPrice,
                decoration: const InputDecoration(labelText: 'Price Range'),
                items: priceOptions
                    .map((priceRange) => DropdownMenuItem<String>(
                          value: priceRange.value,
                          child: Text(priceRange.label),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPrice = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Select a price range' : null,
              ),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: _imageFile == null
                      ? const Center(child: Text('Pick Image'))
                      : Image.file(_imageFile!),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
