import 'package:flutter/services.dart';

class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Remove all non-digit characters
    String digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // Allow up to 15 digits (international standard)
    if (digitsOnly.length > 15) {
      digitsOnly = digitsOnly.substring(0, 15);
    }

    // Format based on length
    String formatted = '';
    if (digitsOnly.isNotEmpty) {
      if (digitsOnly.length <= 4) {
        formatted = digitsOnly;
      } else if (digitsOnly.length <= 8) {
        formatted = '${digitsOnly.substring(0, 4)} ${digitsOnly.substring(4)}';
      } else if (digitsOnly.length <= 12) {
        formatted =
            '${digitsOnly.substring(0, 4)} ${digitsOnly.substring(4, 8)} ${digitsOnly.substring(8)}';
      } else {
        // For numbers longer than 12 digits, format as: 08xx xxxx xxxx xxx
        formatted =
            '${digitsOnly.substring(0, 4)} ${digitsOnly.substring(4, 8)} ${digitsOnly.substring(8, 12)} ${digitsOnly.substring(12)}';
      }
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
