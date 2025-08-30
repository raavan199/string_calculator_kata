class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parts = numbers.split(',');
    if (parts.length == 1) {
      return int.parse(parts[0]);
    }

    // Step 3: handle two numbers
    if (parts.length == 2) {
      return int.parse(parts[0]) + int.parse(parts[1]);
    }

    throw UnsupportedError('More than 2 numbers are not supported yet.');
  }
}
