import 'package:flutter/material.dart';
import 'package:indatu_rental/car/detail_car_page.dart';
import 'package:indatu_rental/Service/auth_service.dart';
import 'package:indatu_rental/Service/car_service.dart';
import 'package:indatu_rental/helper/string_helper.dart';
import 'package:indatu_rental/l10n/app_localizations.dart';

class ListCarPage extends StatefulWidget {
  const ListCarPage({super.key});

  @override
  State<ListCarPage> createState() => _ListCarPageState();
}

class OptionModel {
  final String label;
  final String? value;

  OptionModel({required this.label, required this.value});
}

class CarOptionFactory {
  // These static options are kept for backward compatibility if needed elsewhere
  // The actual options are now created dynamically in the widget with translations
  static final List<OptionModel> priceOptions = [
    OptionModel(label: "All", value: null),
    OptionModel(label: "Rp 200,000/day", value: '200000'),
    OptionModel(label: "Rp 350,000/day", value: '350000'),
    OptionModel(label: "Rp 500,000/day", value: '500000'),
    OptionModel(label: "Rp 750,000/day", value: '750000'),
  ];

  static final List<OptionModel> passengersOptions = [
    OptionModel(label: "All", value: null),
    OptionModel(label: "4", value: '4'),
    OptionModel(label: "6", value: '6'),
    OptionModel(label: "8", value: '8'),
    OptionModel(label: "12", value: '12'),
  ];
}

class _ListCarPageState extends State<ListCarPage> {
  final AuthService _authService = AuthService();
  final CarService _carService = CarService();
  final ScrollController _scrollController = ScrollController();

  List<CarModel> _cars = [];
  List<CarModel> _allCars = []; // Store all cars for price range calculation
  bool _isLoading = true;
  bool _showFilters = false;

  String? _selectedBBM;
  String? _selectedPassengers;

  // Price range slider variables
  double _minPrice = 0;
  double _maxPrice = 1000000;
  RangeValues _selectedPriceRange = const RangeValues(0, 1000000);

  List<String> get bbmOptions => [
    AppLocalizations.of(context)!.all,
    AppLocalizations.of(context)!.fuelConsumptionUnder10,
    AppLocalizations.of(context)!.fuelConsumption10to20,
    AppLocalizations.of(context)!.fuelConsumptionOver20,
  ];

  @override
  void initState() {
    super.initState();
    _fetchCards();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize with localized "All" option
    _selectedBBM ??= AppLocalizations.of(context)!.all;
  }

  void _onScroll() {
    if (_showFilters && _scrollController.offset > 50) {
      setState(() {
        _showFilters = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchCards() async {
    try {
      final cars = await _carService.get();
      setState(() {
        _allCars = cars;
        _isLoading = false;

        // Calculate price range from all cars
        if (cars.isNotEmpty) {
          final prices = cars.map((car) => car.price.toDouble()).toList();
          _minPrice = prices.reduce((a, b) => a < b ? a : b);
          _maxPrice = prices.reduce((a, b) => a > b ? a : b);
          _selectedPriceRange = RangeValues(_minPrice, _maxPrice);
        }

        // Apply filters
        _applyFilters();
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.failedToLoadCars(e.toString()),
          ),
        ),
      );
    }
  }

  void _applyFilters() {
    List<CarModel> filteredCars = List.from(_allCars);

    // Apply price range filter
    filteredCars = filteredCars.where((car) {
      return car.price >= _selectedPriceRange.start &&
          car.price <= _selectedPriceRange.end;
    }).toList();

    // Apply BBM filter
    if (_selectedBBM != null &&
        _selectedBBM != AppLocalizations.of(context)!.all) {
      filteredCars = filteredCars.where((car) {
        if (_selectedBBM ==
            AppLocalizations.of(context)!.fuelConsumptionUnder10) {
          return car.bbmConsumption <= 10;
        } else if (_selectedBBM ==
            AppLocalizations.of(context)!.fuelConsumption10to20) {
          return car.bbmConsumption >= 10 && car.bbmConsumption <= 20;
        } else if (_selectedBBM ==
            AppLocalizations.of(context)!.fuelConsumptionOver20) {
          return car.bbmConsumption > 20;
        }
        return true;
      }).toList();
    }

    // Apply passengers filter
    if (_selectedPassengers != null) {
      final maxPassengers = int.tryParse(_selectedPassengers!);
      if (maxPassengers != null) {
        filteredCars = filteredCars.where((car) {
          return car.maxPassengers == maxPassengers;
        }).toList();
      }
    }

    _cars = filteredCars;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.carList,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Filter Button and Collapsible Section
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Filter Button Header
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _showFilters = !_showFilters;
                            });
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.tune,
                                    color: Colors.blue.shade600,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  AppLocalizations.of(context)!.filterCars,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                                const Spacer(),
                                // Active filter indicator
                                if (_selectedBBM !=
                                        AppLocalizations.of(context)!.all ||
                                    _selectedPassengers != null ||
                                    _isPriceRangeFiltered())
                                  Container(
                                    margin: const EdgeInsets.only(right: 8),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade600,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      _getActiveFilterCount().toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                AnimatedRotation(
                                  turns: _showFilters ? 0.5 : 0,
                                  duration: const Duration(milliseconds: 200),
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Expandable Filters
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: _showFilters
                            ? Column(
                                children: [
                                  const Divider(height: 1),
                                  Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      children: [
                                        // Reset button (only show when filters are active)
                                        if (_selectedBBM !=
                                                AppLocalizations.of(
                                                  context,
                                                )!.all ||
                                            _selectedPassengers != null ||
                                            _isPriceRangeFiltered())
                                          Container(
                                            width: double.infinity,
                                            margin: const EdgeInsets.only(
                                              bottom: 16,
                                            ),
                                            child: TextButton.icon(
                                              onPressed: () {
                                                setState(() {
                                                  _selectedBBM =
                                                      AppLocalizations.of(
                                                        context,
                                                      )!.all;
                                                  _selectedPassengers = null;
                                                  _selectedPriceRange =
                                                      RangeValues(
                                                        _minPrice,
                                                        _maxPrice,
                                                      );
                                                  _applyFilters();
                                                });
                                              },
                                              icon: const Icon(Icons.clear),
                                              label: Text(
                                                AppLocalizations.of(
                                                  context,
                                                )!.resetAllFilters,
                                              ),
                                              style: TextButton.styleFrom(
                                                foregroundColor:
                                                    Colors.red.shade600,
                                                backgroundColor: Colors.red
                                                    .withOpacity(0.1),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 12,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                              ),
                                            ),
                                          ),
                                        // BBM Filter
                                        _buildModernFilter(
                                          AppLocalizations.of(
                                            context,
                                          )!.fuelConsumption,
                                          Icons.local_gas_station_outlined,
                                          Colors.orange,
                                          _selectedBBM ??
                                              AppLocalizations.of(context)!.all,
                                          bbmOptions,
                                          (value) {
                                            setState(() {
                                              _selectedBBM = value;
                                              _applyFilters();
                                            });
                                          },
                                        ),
                                        const SizedBox(height: 16),
                                        // Passengers Filter
                                        _buildModernFilter(
                                          AppLocalizations.of(
                                            context,
                                          )!.passengerCount,
                                          Icons.person_outline,
                                          Colors.green,
                                          _selectedPassengers == null
                                              ? AppLocalizations.of(
                                                  context,
                                                )!.all
                                              : "$_selectedPassengers ${AppLocalizations.of(context)!.people}",
                                          [
                                            AppLocalizations.of(context)!.all,
                                            AppLocalizations.of(
                                              context,
                                            )!.fourPeople,
                                            AppLocalizations.of(
                                              context,
                                            )!.sixPeople,
                                            AppLocalizations.of(
                                              context,
                                            )!.eightPeople,
                                            AppLocalizations.of(
                                              context,
                                            )!.twelvePeople,
                                          ],
                                          (value) {
                                            setState(() {
                                              _selectedPassengers =
                                                  value ==
                                                      AppLocalizations.of(
                                                        context,
                                                      )!.all
                                                  ? null
                                                  : value.replaceAll(
                                                      " ${AppLocalizations.of(context)!.people}",
                                                      "",
                                                    );
                                              _applyFilters();
                                            });
                                          },
                                        ),
                                        const SizedBox(height: 16),
                                        // Price Range Slider
                                        _buildPriceRangeSlider(),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // Cars List
                if (_cars.isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.car_rental_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppLocalizations.of(context)!.noCarData,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_cars.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _cars.length,
                      itemBuilder: (context, index) {
                        final car = _cars[index];
                        return CarCell(
                          card: car,
                          isAdmin: _authService.isLoggedIn(),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailCarPage(carModel: car),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
    );
  }

  int _getActiveFilterCount() {
    int count = 0;
    if (_selectedBBM != null &&
        _selectedBBM != AppLocalizations.of(context)!.all) {
      count++;
    }
    if (_selectedPassengers != null) count++;
    if (_isPriceRangeFiltered()) count++;
    return count;
  }

  bool _isPriceRangeFiltered() {
    return _selectedPriceRange.start != _minPrice ||
        _selectedPriceRange.end != _maxPrice;
  }

  Widget _buildModernFilter(
    String label,
    IconData icon,
    Color color,
    String currentValue,
    List<String> options,
    ValueChanged<String> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, size: 16, color: color),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            color: Colors.grey.shade50,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentValue,
              isExpanded: true,
              icon: Container(
                margin: const EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.grey.shade600,
                  size: 20,
                ),
              ),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
              items: options.map((option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        if (option == currentValue)
                          Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          ),
                        Text(
                          option,
                          style: TextStyle(
                            color: option == currentValue
                                ? color
                                : Colors.black87,
                            fontWeight: option == currentValue
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRangeSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.payments_outlined,
                size: 16,
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              AppLocalizations.of(context)!.rentalPrice,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            color: Colors.grey.shade50,
          ),
          child: Column(
            children: [
              // Price range labels
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rp ${_selectedPriceRange.start.round().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  Text(
                    "Rp ${_selectedPriceRange.end.round().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Range slider
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.blue.shade600,
                  inactiveTrackColor: Colors.blue.shade100,
                  thumbColor: Colors.blue.shade600,
                  overlayColor: Colors.blue.shade100,
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 12,
                  ),
                  overlayShape: const RoundSliderOverlayShape(
                    overlayRadius: 20,
                  ),
                ),
                child: RangeSlider(
                  values: _selectedPriceRange,
                  min: _minPrice,
                  max: _maxPrice,
                  divisions: 20,
                  onChanged: (RangeValues values) {
                    setState(() {
                      _selectedPriceRange = values;
                    });
                  },
                  onChangeEnd: (RangeValues values) {
                    _applyFilters();
                  },
                ),
              ),
              const SizedBox(height: 8),
              // Min and max labels
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Min: Rp ${_minPrice.round().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  Text(
                    "Max: Rp ${_maxPrice.round().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CarCell extends StatelessWidget {
  final CarModel card;
  final bool isAdmin;
  final VoidCallback onTap;

  const CarCell({
    super.key,
    required this.card,
    required this.isAdmin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Car Image
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.grey.shade100),
                    child: Image.network(
                      card.imageURLs.first,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.car_rental,
                            size: 48,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Car Name and Price
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              card.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.of(context)!.availableForRent,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${card.price.toRupiah()}${AppLocalizations.of(context)!.perDay}",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Car Details
                Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 16,
                  ),
                  child: Row(
                    children: [
                      _buildDetailItem(
                        Icons.local_gas_station_outlined,
                        "${card.bbmConsumption} km/L",
                        Colors.orange,
                      ),
                      const SizedBox(width: 24),
                      _buildDetailItem(
                        Icons.person_outline,
                        "${card.maxPassengers} ${AppLocalizations.of(context)!.people}",
                        Colors.green,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String text, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
