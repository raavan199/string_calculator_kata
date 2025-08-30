class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Split numbers by comma
    final parts = numbers.split(',');

    if (parts.length == 1) {
      return int.parse(parts[0]);
    }

    if (parts.length == 2) {
      return int.parse(parts[0]) + int.parse(parts[1]);
    }

    throw UnsupportedError("Only up to 2 numbers are supported in Step 2");
  }
}
