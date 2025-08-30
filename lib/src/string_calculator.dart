class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Default delimiters
    final delimiters = [',', '\n'];
    String input = numbers;

    // Check for custom delimiter in format //[***]\n
    final customDelimiterPattern = RegExp(r'^//\[(.+)\]\n');
    final match = customDelimiterPattern.firstMatch(numbers);

    if (match != null) {
      final customDelimiter = match.group(1)!;
      delimiters.add(customDelimiter);
      input = numbers.substring(match.end); // Remove the custom delimiter declaration
    }

    // Build regex dynamically for multiple delimiters
    final regex = RegExp(delimiters.map(RegExp.escape).join('|'));

    final nums = input.split(regex).map((n) => n.isEmpty ? 0 : int.parse(n));

    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("Negatives not allowed: $negatives");
    }

    return nums.where((n) => n <= 1000).reduce((a, b) => a + b);
  }
}
