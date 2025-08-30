class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Split on both commas and newlines
    final parts = numbers.split(RegExp(r'[,\n]'));

    final sum = parts.map(int.parse).reduce((a, b) => a + b);
    return sum;
  }
}
