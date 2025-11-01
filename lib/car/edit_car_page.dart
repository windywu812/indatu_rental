import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:indatu_rental/Service/car_service.dart';
import 'package:indatu_rental/car/list_car_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditCarPage extends StatefulWidget {
  final CarModel car;
  final VoidCallback onSuccess;

  const EditCarPage({super.key, required this.car, required this.onSuccess});

  @override
  _EditCarPageState createState() => _EditCarPageState();
}

class _EditCarPageState extends State<EditCarPage> {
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
  final _imageStorage = Supabase.instance.client.storage.from('images');

  String? _selectedMaxPassengers;
  String? _selectedPrice;
  String? _initialImageUrl;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.car.name;
    _bbmConsumptionController.text = widget.car.bbmConsumption.toString();
    _selectedMaxPassengers = widget.car.maxPassengers.toString();
    _selectedPrice = widget.car.price.toString();
    _initialImageUrl =
        widget.car.imageURLs.isNotEmpty ? widget.car.imageURLs.first : null;
  }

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
    if (_imageFile == null) return _initialImageUrl;

    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();
      await _imageStorage.upload(fileName, _imageFile!);
      return _imageStorage.getPublicUrl(fileName);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Upload Error: $e')));
      return null;
    }
  }

  Future<void> _delete() async {
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Confirm Delete'),
          content: const Text(
              'Are you sure you want to delete this car? This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false), // Cancel
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true), // Confirm
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );

      if (confirmed == false) {
        return;
      }

      await _carService.delete(widget.car.id);
      await _imageStorage.remove(widget.car.imageURLs);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Car deleted successfully!')),
      );

      widget.onSuccess();
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting car: $e')),
      );
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final imageUrl = await _uploadImage();
      if (imageUrl == null) return;

      try {
        await _carService.update(
          CarModel(
            id: widget.car.id, // Use existing ID
            name: _nameController.text,
            maxPassengers: int.parse(_selectedMaxPassengers ?? "0"),
            bbmConsumption: double.parse(_bbmConsumptionController.text),
            price: int.parse(_selectedPrice ?? '0'),
            imageURLs: [imageUrl],
            bookedDates: widget.car.bookedDates,
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Car updated successfully!')));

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
      appBar: AppBar(title: const Text('Edit Car')),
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
                      ? (_initialImageUrl != null
                          ? Image.network(_initialImageUrl!)
                          : const Center(child: Text('Pick Image')))
                      : Image.file(_imageFile!),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[300],
                      ),
                      onPressed: _delete,
                      child: const Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Update'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
