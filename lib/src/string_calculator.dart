class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',|\n'; // default delimiters: comma or newline
    String input = numbers;

    // check if custom delimiter is defined
    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      delimiter = RegExp.escape(numbers.substring(2, delimiterEndIndex));
      input = numbers.substring(delimiterEndIndex + 1);
    }

    final parts = input.split(RegExp(delimiter));
    return parts.map((e) => int.parse(e)).reduce((a, b) => a + b);
  }
}
