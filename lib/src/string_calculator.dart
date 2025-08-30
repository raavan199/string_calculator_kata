class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Default delimiters
    final delimiters = [',', '\n'];
    String numString = numbers;

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      final delimiterPart = numbers.substring(2, delimiterEndIndex);

      final customDelimiters = RegExp(r'\[(.*?)\]')
          .allMatches(delimiterPart)
          .map((m) => m.group(1)!)
          .toList();

      if (customDelimiters.isNotEmpty) {
        delimiters.addAll(customDelimiters);
      } else {
        delimiters.add(delimiterPart);
      }

      numString = numbers.substring(delimiterEndIndex + 1);
    }

    // Create regex pattern for all delimiters
    final pattern = RegExp(delimiters.map(RegExp.escape).join('|'));
    final parts = numString.split(pattern);

    final nums = parts.where((p) => p.isNotEmpty).map(int.parse).toList();

    // Handle negatives
    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("Negatives not allowed: ${negatives.join(', ')}");
    }

    // ✅ Ignore numbers > 1000
    return nums.where((n) => n <= 1000).fold(0, (a, b) => a + b);
  }
}
