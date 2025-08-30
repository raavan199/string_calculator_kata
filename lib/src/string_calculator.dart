class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Split by comma and convert all to integers
    final numList = numbers.split(',').map(int.parse).toList();

    // Sum all numbers
    return numList.fold(0, (sum, n) => sum + n);
  }
}
