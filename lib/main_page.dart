import 'package:flutter/material.dart';
import 'package:indatu_rental/car/list_car_page.dart';
import 'package:indatu_rental/booking/booking_page.dart';
import 'package:indatu_rental/profile/profile_page.dart';
import 'package:indatu_rental/l1on/app_localizations.dart';

class MainPage extends StatefulWidget {
  final Locale currentLocale;
  final VoidCallback onLocaleChange;
  final VoidCallback onSignedOut;

  const MainPage({
    super.key,
    required this.currentLocale,
    required this.onLocaleChange,
    required this.onSignedOut,
  });

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  List<Widget> get _pages => [
        const ListCarPage(),
        const BookingPage(),
        ProfilePage(
          currentLocale: widget.currentLocale,
          onLocaleChange: widget.onLocaleChange,
          onSignedOut: widget.onSignedOut,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: Icons.car_rental_outlined,
                  activeIcon: Icons.car_rental,
                  label: AppLocalizations.of(context)!.rental,
                  index: 0,
                ),
                _buildNavItem(
                  icon: Icons.shopping_cart_outlined,
                  activeIcon: Icons.shopping_cart,
                  label: AppLocalizations.of(context)!.order,
                  index: 1,
                ),
                _buildNavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: AppLocalizations.of(context)!.profile,
                  index: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.blue.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: isActive ? Colors.blue : Colors.grey,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
