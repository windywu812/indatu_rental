extension RupiahFormatter on int {
  String toRupiah() {
    String priceStr = toString();
    String result = '';
    int count = 0;

    // Iterate over the price string in reverse to add dots every three digits
    for (int i = priceStr.length - 1; i >= 0; i--) {
      result = priceStr[i] + result;
      count++;
      if (count % 3 == 0 && i != 0) {
        result = '.$result';
      }
    }

    return 'Rp $result';
  }
}
